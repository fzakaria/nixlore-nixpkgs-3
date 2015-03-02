From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd timer units should be started / restarted on switch
Date: Mon, 02 Mar 2015 22:05:46 +0000
Message-ID: <6632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6632
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a systemd timer which I'm deploying via nixops. So I have a line like this:

``` nix
        require = [ ./sentry/module.nix ./backups.nix ];
```

and [2]  is my backups.nix module. I'd argue that new timer units should be started the same way .service units are started which I believe happens in [1].

I can have a look but wanted to record this so I won't forget.

[1]
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl

[2]

``` nix
{
  options = {};
  config = {
    systemd.timers."backups" = {
      timerConfig.OnBootSec = "15min";
      timerConfig.OnUnitActiveSec = "70min";
      timerConfig.Unit = "backups.service";
    };
    systemd.services."backups" = {
      path = [
        pkgs.nixops
        pkgs.openssh
        pkgs.nix
      ];
      serviceConfig.ExecStart = "/bin/sh ls";
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6632
