From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre broken by RPATH check
Date: Fri, 26 May 2017 21:31:54 +0000
Message-ID: <26140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26140
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

94d164dd7f introduces an RPATH check that causes `calibre` to fail to build

### Steps to reproduce

Try to rebuild `calibre`, you'll end up with the following failure:

```
[q[pchecking for references to /tmp/nix-build-calibre-2.84.0.drv-0 in /nix/store/q2q28k9y6jqx5av2kwpkhlvn080yb53q-calibre-2.84.0...
RPATH of binary /nix/store/q2q28k9y6jqx5av2kwpkhlvn080yb53q-calibre-2.84.0/lib/calibre/calibre/plugins/libheadless.so contains a forbidden reference to /tmp/nix-build-calibre-2.84.0.drv-0
```

This is after the following shows up in the log:
```
[pshrinking RPATHs of ELF executables and libraries in /nix/store/q2q28k9y6jqx5av2kwpkhlvn080yb53q-calibre-2.84.0
shrinking /nix/store/q2q28k9y6jqx5av2kwpkhlvn080yb53q-calibre-2.84.0/lib/calibre/calibre/plugins/libheadless.so
```

Duplicating the changes made in, say, cbdcc20e77, don't fix the issue.

@edolstra, @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26140
