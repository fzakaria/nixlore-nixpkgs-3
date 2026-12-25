From: "nag2548" <nag2548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eddie: eddie-ui cannot elevate: "client not in elevated directory"
Date: Fri, 25 Dec 2026 11:16:35 +0000
Message-ID: <607187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607187
X-GitHub-Login: nag2548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

27.05.20261216.23bf328, rev 23bf3288d87fd6d46b0f2ef6e7050b770839f5d6, x86_64-linux

### Package

`eddie` 2.27.3

### Steps to reproduce

1. Install `eddie`.
2. Run `eddie-ui`.

### Actual behaviour

    Unable to obtain elevated privileges (required): Unable to start (Client not allowed:
    Integrity check failed (client not in elevated directory)).

### Expected behaviour

The GUI elevates and starts.

### Cause

The elevated helper only accepts a client whose executable (`/proc/<pid>/exe`) is in the helper's own directory (`IBase::IntegrityCheckFileKnown` in `src/Lib.CLI.Elevated/src/ibase.cpp`).

The helper is in `$out/lib/eddie-ui`, but `bin/eddie-ui` runs `App.Forms.Linux.exe` with `${mono}/bin/mono`, so the client executable is in the mono store path.

Upstream avoids this by building the GUI into a native binary with `mkbundle` (`repository/linux_portable/build.sh`) and installing it next to the helper.

The same version was backported to release-26.11 (#598150); I have not tested that branch.

### Workaround

This override copies `mono` next to the helper, and the GUI then works:
```nix
eddie.overrideAttrs (old: {
  postFixup = (old.postFixup or "") + ''
    cp -L ${mono}/bin/mono $out/lib/eddie-ui/mono
    substituteInPlace $out/bin/eddie-ui \
      --replace-fail ${mono}/bin/mono $out/lib/eddie-ui/mono
  '';
})
```
A proper fix could do the same in the package, or build with `mkbundle` as upstream does.

_Diagnosed and drafted with Claude Code._

### Notify maintainers

@ryand56

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607187
