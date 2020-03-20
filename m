From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Fri, 20 Mar 2020 22:25:27 +0000
Message-ID: <49415.c601936292@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-601936292
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into the same problem at Awake Security.  I found the root cause here and I have a minimal reproduction.

First off, here is the reproducing NixOS configuration (for EC2, which you can tweak to your desired physical configuration):
```nix
let
  # To reproduce the bug:
  #
  # * Deploy this configuration "as is"
  # * Then increment "FOO" to "1"
  # * Then redeploy the configuration
  #
  # If the reproduction succeeds the `restart-child` service should still be
  # erroneously displaying `0` instead of `1`
  FOO = "0";

in
  { imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];

    ec2.hvm = true;

    # This is the service that the `switch-to-configuration` script will fail to
    # update correctly.  This service prints the value of the `FOO` environment
    # variable and will always lag behind by one deploy due to being prematurely
    # restarted in the middle of a `switch-to-configuration` step.
    systemd.services.restart-child = {
      enable = true;

      wantedBy = [ "restart-parent.service" ];

      environment = { inherit FOO; };

      script = ''
        while true; do echo "$FOO"; sleep 1; done
      '';
    };

    # This service is responsible for restarting `restart-child` every second,
    # since the bug is triggered by prematurely restarting a service that is
    # being upgraded by NixOS.
    systemd.services.restart-parent = {
      enable = true;

      wantedBy = [ "multi-user.target" ];

      script = "\n";
    };

    systemd.timers.restart-parent = {
      wantedBy = [ "timers.target" ];

      timerConfig = {
        Type = "oneshot";

        OnUnitInactiveSec = "1s";

        AccuracySec = "1s";
      };
    };

    # This service adds a delay to the `systemctl stop …` step of the
    # `switch-to-configuration` script so that the `restart-parent` service has
    # enough time to restart the `restart-child` service.
    systemd.services.delay-stop = {
      enable = true;

      wantedBy = [ "multi-user.target" ];

      environment = { inherit FOO; };

      script = ''
        while true; do sleep 1; done
      '';

      # The purpose of this `preStop` delay is to give the `restart-parent`
      # service a chance to restart the `restart-child` service before
      # the `switch-to-configuration` script can run `systemctl daemon-reload`
      preStop = ''
        sleep 10
      '';
    };
  }
```
Here's the explanation of what triggers the bug:

* The user runs the `switch-to-configuration switch` script (either directly or indirectly via `nixos-rebuild switch`), which normally performs the following actions:
    * `systemctl stop` all changed services
    * `systemctl daemon-reload` to load the service changes
    * `systemctl start` all changed services
* In the middle of the `systemctl stop` something else on the machine prematurely restarts one of the services being stopped
    * This prematurely restarted service will still reflect the old NixOS configuration
* `systemctl daemon-reload` does nothing to interrupt this stale running service
    * I am fairly certain this is `systemd` behaving as expected
* `systemctl start` does nothing to replace the old running service (because it's already running, albeit stale)
    * I'm also fairly certain this is `systemd` behaving as expected

This leads me to conclude that this is a NixOS bug and not a `systemd` bug.  Specifically, I believe the most appropriate fix is to change the `switch-to-configuration` script to replace `systemctl start` with `systemctl restart`.
