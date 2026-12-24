From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotools: remove GOTOOLDIR hook
Date: Thu, 24 Dec 2026 08:07:14 +0000
Message-ID: <606810.patch.93c2828813e2@nixpkgs.nixlore.dev>
In-Reply-To: <606810@nixpkgs.nixlore.dev>
References: <606810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606810/commits/93c2828813e215f75a6086ab9df765187c48a4d2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing this effectively neutralizes one of the Go toolchain's patches.
Having this variable causes us to break in behavior from upstream and other
distributions, as the tools which can be found at this variable are different
on NixOS than in any other environment. None of the in-tree dependents are
affected by dropping this, so remove it as a first step towards removing the
patch to the tooclhain.
---
 pkgs/by-name/go/gotools/package.nix   | 7 -------
 pkgs/by-name/go/gotools/setup-hook.sh | 1 -
 2 files changed, 8 deletions(-)
 delete mode 100644 pkgs/by-name/go/gotools/setup-hook.sh

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index d196cc04ac58..8ecec0978158 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -49,13 +49,6 @@ buildGoModule (finalAttrs: {
   # directory created for the actual package and fails.
   checkFlags = [ "-skip=^TestToolsCopyright$" ];
 
-  # Set GOTOOLDIR for derivations adding this to buildInputs
-  postInstall = ''
-    mkdir -p $out/nix-support
-    substitute ${./setup-hook.sh} $out/nix-support/setup-hook \
-      --subst-var-by bin $out
-  '';
-
   postFixup = ''
     wrapProgram $out/bin/goimports \
       --suffix PATH : ${lib.makeBinPath [ go ]}
diff --git a/pkgs/by-name/go/gotools/setup-hook.sh b/pkgs/by-name/go/gotools/setup-hook.sh
deleted file mode 100644
index e354e50c35aa..000000000000
--- a/pkgs/by-name/go/gotools/setup-hook.sh
+++ /dev/null
@@ -1 +0,0 @@
-export GOTOOLDIR=@bin@/bin
