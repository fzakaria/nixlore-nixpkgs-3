From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/profile-sync-daemon: psd can never unmount its overlay (uses the non-setuid fusermount3 from the store)
Date: Thu, 17 Dec 2026 21:37:48 +0000
Message-ID: <603947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603947
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217213748.tiZeSunIzwwvJHrQQ1ZYVFuHAVGUycXw9eVdIw2yyds@z>

### Describe the bug

`profile-sync-daemon unsync` (the `ExecStop` of `psd.service`) unmounts the profile overlay with a bare `fusermount3 -u`. On NixOS that resolves to `${fuse3}/bin/fusermount3`, which is not setuid, so every unmount fails:

```
profile-sync-daemon[9235]: fusermount3: failed to unmount /run/user/1000/psd/pascal-firefox-redflake: Operation not permitted
profile-sync-daemon[9236]: rm: cannot remove '/run/user/1000/psd/pascal-firefox-redflake': Device or resource busy
profile-sync-daemon[9148]: firefox unsync successful
```

Mounting works because fuse-overlayfs/libfuse find `/run/wrappers/bin/fusermount3` on their own; only psd's own `fusermount3` calls are affected.

Same symptom as upstream graysky2/profile-sync-daemon#416 (unsync never unmounts), but a different cause: that one was psd calling fuse2's `fusermount` and is fixed upstream; this one is NixOS-specific and still happens with `fusermount3`.

Why it resolves to the store binary:

- The unit's `path` has no `/run/wrappers`: https://github.com/NixOS/nixpkgs/blob/ab71120657ea/nixos/modules/services/desktops/profile-sync-daemon.nix#L42-L49
- The package appends `${fuse3}/bin` to `PATH` inside the script: https://github.com/NixOS/nixpkgs/blob/ab71120657ea/pkgs/by-name/pr/profile-sync-daemon/package.nix#L32-L33

### Impact

With 7.04 (current nixpkgs) this loses data: after the failed unmount, unsync runs `rm -rf "$TMP" "$UPPER" "$WORK"` through the still-mounted overlay. psd 8.0 (#581481) refuses to `rm -rf` through a live mount, but stop would still fail to unmount on every run.

### Steps to reproduce

1. `services.psd.enable = true;` with Firefox in `BROWSERS`
2. Log in, let psd sync, close the browser.
3. `systemctl --user stop psd` and check `journalctl --user -u psd`: `fusermount3: ... Operation not permitted`.

### Possible fix

Either put the wrapper first in the module, which is what I'm using as a workaround:

```nix
systemd.user.services.psd.path = lib.mkBefore [ "/run/wrappers" ];
```

or patch the package to call `/run/wrappers/bin/fusermount3` directly, like it already does for `sudo` (`--replace-fail "sudo " "/run/wrappers/bin/sudo "`).

### Metadata

- profile-sync-daemon 7.04, fuse 3.18.2, fuse-overlayfs 1.18
- NixOS 26.11 (stable), systemd 262

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603947
