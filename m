From: "Shane" <me@shane.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: Temporarily unbreak hydra with the deprecated lib.closePropagation
Date: Sun, 15 Dec 2019 12:13:45 +0000
Message-ID: <75689.patch.8acf3405ca85@nixpkgs.nixlore.dev>
In-Reply-To: <75689@nixpkgs.nixlore.dev>
References: <75689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75689/commits/8acf3405ca85b7b3caa556feafc9413a29e7e2f0
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra fails to start on recent recent nixpkgs due to a change in Perl packaging: this has been reported in #72783. @conferno in that thread suggested using lib.closePropagation as a fix, which is apparently deprecated, but works for now.
---
 pkgs/development/tools/misc/hydra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index 4a65d0888347..f8b04af3f974 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -15,7 +15,7 @@ else
 let
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
-    paths = with perlPackages;
+    paths = with perlPackages; lib.closePropagation
       [ ModulePluggable
         CatalystActionREST
         CatalystAuthenticationStoreDBIxClass
