From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] !fixup pkgs/top-level: introduce `configs` argument and marry `nixpkgs.config` of NixOS to it
Date: Sat, 09 Mar 2019 14:42:11 +0000
Message-ID: <57123.patch.db773249693e@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/db773249693e86325c065985a25f10b9dcd5037b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 075bc431321d..2fdba23d1c97 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -58,10 +58,10 @@ in let
                 else lib.systems.elaborate crossSystem0;
 
   # Massage e into a NixOS module.
+  # We need all this stuff only because we want to support unknown options,
+  # without them this can be simplified a lot.
   mkModule = e: { options, ... }@args:
     let
-      # We need all this stuff only because we want to support unknown options,
-      # without them this can be simplified a lot.
       unify = file: value: lib.unifyModuleSyntax file file (lib.applyIfFunction file value args);
 
       fake = "nixpkgs.configs element";
@@ -112,14 +112,6 @@ in let
   # compiling toolchains and 32-bit packages on x86_64). In both those cases we
   # want the provided non-native `localSystem` argument to affect the stdenv
   # chosen.
-  #
-  # NB!!! This thing gets its `config` argument from `args`, i.e. it's actually
-  # `config0`. It is important to keep it to `config0` format (as opposed to the
-  # result of `evalModules`, i.e. the `config` variable above) throughout all
-  # nixpkgs evaluations since the above function `config0 -> config` implemented
-  # via `evalModules` is not idempotent. In other words, if you add `config` to
-  # `newArgs`, expect strange very hard to debug errors! (Yes, I'm speaking from
-  # experience here.)
   nixpkgsFun = newArgs: import ./. (args // newArgs);
 
   # Partially apply some arguments for building bootstraping stage pkgs
