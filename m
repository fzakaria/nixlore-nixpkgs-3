From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch/test not always respecting systemd conflicts
Date: Mon, 30 Oct 2017 15:37:58 +0000
Message-ID: <30972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30972
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `switch-to-configuration.pl` script does not always handle conflicts 
between systemd units well. Here are three example configurations, which
results in the same state after a boot, but differs after running `nixos-rebuild switch`.
The expected state is, the `sa.service` should be stopped and the `sb.service`
should be running.

- First case: booth services are wanted by same target and everything works as expected.

```
  systemd.services."sa" = {
    script = "echo service-a";
    wantedBy = [ "graphical.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };

  systemd.services."sb" = {
    script = "echo service-b";
    wantedBy = [ "graphical.target" ];
    after = [ "sa.service" ];
    conflicts = [ "sa.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };
```

- Second case: services are wanted by different targets. Now on every configuration switch, both services are started and stopped, but final state is ok. This completely bypass checking for `X-RestartIfChanged` flag in service unit file and is especially nasty for services, which should not be restarted.

 ```
  systemd.services."sa" = {
    script = "echo service-a";
    wantedBy = [ "basic.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };

  systemd.services."sb" = {
    script = "echo service-b";
    wantedBy = [ "graphical.target" ];
    after = [ "sa.service" ];
    conflicts = [ "sa.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };
 ```
 and log from switch:
 ```
systemd[1]: Stopped sb.service.
systemd[1]: Starting sa.service...
sa-start[8593]: service-a
systemd[1]: Started sa.service.
systemd[1]: Stopped sa.service.
systemd[1]: Starting sb.service...
sb-start[8594]: service-b
systemd[1]: Started sb.service.
 ```
- Third case: services are wanted by different targets, but targets are started in the wrong order when switching configuration. The result is that the `sa.service` is running and the `sb.service` is stopped.

```
  systemd.services."sa" = {
    script = "echo service-a";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };

  systemd.services."sb" = {
    script = "echo service-b";
    wantedBy = [ "graphical.target" ];
    after = [ "sa.service" ];
    conflicts = [ "sa.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };
```
 and log from switch:
```
systemd[1]: Stopped sa.service.
systemd[1]: Starting sb.service...
sb-start[12637]: service-b
systemd[1]: Started sb.service.
systemd[1]: Stopped sb.service.
systemd[1]: Starting sa.service...
sa-start[12645]: service-a
systemd[1]: Started sa.service.
```

It its cause by `switch-to-configuration.pl` trying to start all active targets (and not respecting order between targets).
I think this is a minor issue but cloud be quiet surprising like in #21439. At least, this behavior should be somehow documented. And maybe add a new config options for targets to be skipped by `switch-to-configuration.pl`, like for services, to have a  workaround for some cases.

### Steps to reproduce

Add any example to `configuration.nix`, run `nixos-rebuild switch` and compare status of `sa.service` and `sb.service` before and after.

## Technical details

* System: NixOS: 17.09
* Nix version: 1.11.15
* Nixpkgs version: 17.09.1880.ac2bb5684c
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30972
