From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Tue, 26 Apr 2016 09:34:32 +0000
Message-ID: <10851.c214683948@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-214683948
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Hm, I can't get it to work. I have a `nixpkgs` repo with the following change:

```
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index f9c81df..29b8b9e 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -44,7 +44,13 @@
   # Additional list of packages, similar to defaultPackages, which is used
   # to apply security fixes to a few packages which would be compiled, and
   # to patch any of their dependencies, to have a fast turn-around.
-, quickfixPackages ? null
+, quickfixPackages ? if builtins.pathExists ../../quickfix then {
+    adapters = import ../../quickfix/pkgs/stdenv/adapters.nix;
+    builders = import ../../quickfix/pkgs/build-support/trivial-builders.nix;
+    stdenv = import ../../quickfix/pkgs/top-level/stdenv.nix;
+    all = import ../../quickfix/pkgs/top-level/all-packages.nix;
+    aliases = import ../../quickfix/pkgs/top-level/aliases.nix;
+  } else null

   # When a set of quickfix packages is defined, this flag is used to enable
   # patching packages which are depending on the packages which are updated
```

And a `quickfix` subdirectory with this change:

```
diff --git a/pkgs/development/libraries/glibc/builder.sh b/pkgs/development/libraries/glibc/builder.sh
index 85f27c7..7804c4b 100644
--- a/pkgs/development/libraries/glibc/builder.sh
+++ b/pkgs/development/libraries/glibc/builder.sh
@@ -1,6 +1,8 @@
 # Glibc cannot have itself in its RPATH.
 export NIX_NO_SELF_RPATH=1

+echo PATCHED
+
 source $stdenv/setup

 postConfigure() {
```

However, building a package in the top-level `nixpkgs` gives an unchanged package straight from the binary cache:

```
$ nix-build -A hello
/nix/store/1i31yv0ik8s4h9fc4pqainrlsmrgckgs-hello-2.10
```

OTOH, doing `nix-build -A glibc` does yield the patched glibc from `quickfix`. But `nix-build -A stdenv` starts rebuilding everything that depends on glibc.
