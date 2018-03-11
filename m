From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dfhack is mysteriously the wrong version
Date: Sun, 11 Mar 2018 18:00:32 +0000
Message-ID: <36819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36819
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`dfhack` obtained from the binary cache, and built by myself, is at version 0.44.05-alpha1 despite its nix-expression indicating it should be at version 0.44.05-r2:
```nix
let
  dfVersion = "0.44.05";
  version = "${dfVersion}-r2";
  rev = "refs/tags/${version}";
  sha256 = "1hr3qsx7rd36syw7dfp4lh8kpmz1pvva757za2yn34hj1jm4nh52";
```
is in `<nixpkgs>/pkgs/games/dwarf-fortress/dfhack/default.nix`.
I don't think this is a bug on my machine alone, and I have no idea what is causing it.

A workaround is to change the `rev` and `sha256` above:
```diff
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index ca64045b185..c6e6c7f354f 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -6,8 +6,8 @@
 let
   dfVersion = "0.44.05";
   version = "${dfVersion}-r2";
-  rev = "refs/tags/${version}";
-  sha256 = "1hr3qsx7rd36syw7dfp4lh8kpmz1pvva757za2yn34hj1jm4nh52";
+  rev = "0e7ab27850821993ebc317bed9dc0135f030a3e5";
+  sha256 = "1cwifdhi48a976xc472nf6q2k0ibwqffil5a4llcymcxdbgxdcc9";
 
   # revision of library/xml submodule
   xmlRev = "2794f8a6d7405d4858bac486a0bb17b94740c142";
```
(This really ought not to fix things though because the `rev`s should be the same!)

### Steps to reproduce
In a `nixpkgs` checkout, at version cc4677c36ee8d880e881459ad114fd2224b3ac1c (currently where `nixos-unstable` points to):
```
 ❯ nix-build -A dwarf-fortress-packages.dfhack
/nix/store/fpr89xjrh0f0ll817ylkvwnckslb1q77-dfhack-0.44.05-r2

 ❯ nix-build -A dwarf-fortress-packages.dfhack --check
checking outputs of '/nix/store/9ci9ym0arqfcyqi77kgc7nbsdjk2kc3d-dfhack-0.44.05-r2.drv'...
unpacking sources
unpacking source archive /nix/store/byg9jvvdr8w02pjk5m8af03wbbivw2jc-dfhack
source root is dfhack
patching sources
applying patch /nix/store/g3rhdrcw6y8lafibyxlan9k4yh7qyk78-fix-stonesense.patch
…
```
Then observe the version information in `/nix/store/byg9jvvdr8w02pjk5m8af03wbbivw2jc-dfhack/CMakeLists.txt` indicates the source is outdated:
```
 ❯ grep DFHACK_RELEASE /nix/store/byg9jvvdr8w02pjk5m8af03wbbivw2jc-dfhack/CMakeLists.txt
set(DFHACK_RELEASE "alpha1")
set(DFHACK_VERSION "${DF_VERSION}-${DFHACK_RELEASE}")
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(nick): `"nixpkgs-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36819
