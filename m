From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] mamba-cpp: enable version check
Date: Thu, 31 Dec 2026 11:24:32 +0000
Message-ID: <609787.patch.2105f2b0bd20@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/2105f2b0bd2054bc51f99b31a0d5bd5868a63382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112432.2i3F-uIsA6LhkW0qHJEn7FwQklSu8xiaY5gNML341jU@z>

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
