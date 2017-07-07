From: "Nicholas Clarke" <nick@topos.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Fix `hastache` build error.
Date: Fri, 07 Jul 2017 14:24:52 +0000
Message-ID: <27209.patch.77cfb96fb177@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209/commits/77cfb96fb177e3ba95104be0869c6f8315669769
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hastache` has no binary output but for `mkReadme`, so disable the
separate bin output and keep removing the `mkReadme`.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5ab9ed11469d..25054d65e297 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -862,6 +862,7 @@ self: super: {
   # Don't install internal mkReadme tool.
   hastache = overrideCabal super.hastache (drv: {
     doCheck = false;
+    enableSeparateBinOutput = false;
     postInstall = "rm $out/bin/mkReadme && rmdir $out/bin";
   });
 
