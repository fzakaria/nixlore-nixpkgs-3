From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] mamba-cpp: enable version check
Date: Mon, 28 Dec 2026 03:21:10 +0000
Message-ID: <608326.patch.2105f2b0bd20@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/2105f2b0bd2054bc51f99b31a0d5bd5868a63382
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ifae79a49c010f41f94e0a0ba74d844856a6a6964
---
 pkgs/by-name/ma/mamba-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
index d362aa0941da..0f266acc7ac2 100644
--- a/pkgs/by-name/ma/mamba-cpp/package.nix
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BUILD_LIBMAMBA" false)
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   postInstall = ''
