From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libvpl: fix static builds
Date: Sun, 27 Dec 2026 20:55:08 +0000
Message-ID: <608212.patch.d2814a49c224@nixpkgs.nixlore.dev>
In-Reply-To: <608212@nixpkgs.nixlore.dev>
References: <608212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608212/commits/d2814a49c224253c8c59e92b34f203e3fdf819df
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libvpl/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index 722be2dc7f08..9d3456b5baf9 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -40,7 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
-  doCheck = true;
+  # The dispatcher tests load shared libraries as mock runtimes.
+  doCheck = !stdenv.hostPlatform.isStatic;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ pkgConfigCheckHook ];
