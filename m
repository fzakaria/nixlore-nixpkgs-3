From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] profile-sync-daemon: 5.53 -> 6.33
Date: Wed, 05 Sep 2018 17:26:23 +0000
Message-ID: <46106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46106
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outdated package

This change is somewhat major in that the service transitioned from being a
systemd system service to a systemd user service. Hence I thought it was
appropriate to do away with the NixOS module altogether as modules are not
user-centric. I would suggest the following be used as a template, in
`/etc/nixos/configuration.nix`:
```nix
services.logind.extraConfig = "RuntimeDirectorySize=50%";
systemd = {
  user = {
    services = {
      psd = {
        description = "Profile Sync daemon";
        wants = [ "psd-resync.service" "local-fs.target" ];
        wantedBy = [ "multi-user.target" ];

        path = with pkgs; [ rsync kmod gawk nettools profile-sync-daemon ];

        unitConfig = {
          RequiresMountsFor = [ "/home/" ];
        };

        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = "yes";
          ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon sync";
          ExecStop = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon unsync";
        };
      };

      psd-resync = {
        description = "Timed profile resync";
        after = [ "psd.service" ];
        wants = [ "psd-resync.timer" ];
        partOf = [ "psd.service" ];

        path = with pkgs; [ rsync kmod gawk nettools profile-sync-daemon ];

        serviceConfig = {
          Type = "oneshot";
          ExecStart = "${pkgs.profile-sync-daemon}/bin/profile-sync-daemon resync";
        };
      };
    };

    timers.psd-resync = {
      description = "Timer for profile sync daemon";
      partOf = [ "psd-resync.service" "psd.service" ];

      timerConfig = {
        OnUnitActiveSec = "1h";
      };
    };
  };
};
```
Note that the `VOLATILE` configuration option previously used to specify the
cache location has been deprecated (which is arguably a poor choice), and now
cache is stored in `$XDG_RUNTIME_DIR`. This is quite small on NixOS, so that's
what the `logind` line changes.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46106
base-commit: 595ae18797d5a37ca93c84d4382bf733f4f08fc4
