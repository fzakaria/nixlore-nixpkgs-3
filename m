From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing systemd service wrongly generated
Date: Sun, 24 Jul 2016 10:47:29 +0000
Message-ID: <17229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17229
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Syncthing systemd system service as currently generated misses `ExecStart` and `ExecStop` lines.

From what I can tell, given it contains only After=/Description=/Environment= lines, it looks like only `header` (as defined in the nix expression) is used to build the service, instead of the complete set union.
### Steps to reproduce

Add the following lines to `configuration.nix`:

```
  services.syncthing.enable = true;
  services.syncthing.user = "ekleog";
```

Run `nixos-rebuild switch`.

Open `/etc/systemd/system/syncthing.service`. Notice the lines `ExecStart` and `ExecStop` are missing, thus making the service impossible to launch.
## Technical details
- System: NixOS: 16.09pre87355.a18abd2 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre87355.a18abd2

The systemd service, as defined in `/root/.nix-defexpr/channels/nixos/nixos/modules/services/networking/syncthing.nix` (hopefully this is actually the installed nix expression ; I installed earlier today and am not yet used to nix) contains the following statement:

```
    systemd.services.syncthing = mkIf cfg.systemService
      header // {
        wantedBy = [ "multi-user.target" ];
        serviceConfig = service // {
          User = cfg.user;
          Group = cfg.group;
          PermissionsStartOnly = true;
          ExecStart = "${cfg.package}/bin/syncthing -no-browser -home=${cfg.dataDir}";
        };
      };
```

I guess the issue may come from https://github.com/NixOS/nixpkgs/commit/267e362fbc41dffd0d978ab5c8d91668b5d7d8fc ; as it is most likely a recent bug as no one seems to have reported it yet. Moreover, the generated service contains what looks to me like what the output would be if only `mkIf cfg.systemService header` was present.

I would guess it is just lacking parenthesis around the set union ; but don't know how to test it without starting a complete development environment for NixOS -- thing I am not yet ready to do, given I don't know if I'll stay on NixOS more than a few days (even though the first day is really promising!).

Thanks for your work!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17229
