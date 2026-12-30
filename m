From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] nuttcp: fix missing man page
Date: Wed, 30 Dec 2026 12:30:11 +0000
Message-ID: <609411.patch.21a9d365dca9@nixpkgs.nixlore.dev>
In-Reply-To: <609411@nixpkgs.nixlore.dev>
References: <609411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609411/commits/21a9d365dca969ef12555c47d0b5023d09c28854
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/nu/nuttcp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nu/nuttcp/package.nix b/pkgs/by-name/nu/nuttcp/package.nix
index ea7457e581f0..ab8fc4a8d9f5 100644
--- a/pkgs/by-name/nu/nuttcp/package.nix
+++ b/pkgs/by-name/nu/nuttcp/package.nix
@@ -21,8 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp nuttcp-${finalAttrs.version} $out/bin/nuttcp
+
+    runHook postInstall
   '';
 
   postInstall = ''
