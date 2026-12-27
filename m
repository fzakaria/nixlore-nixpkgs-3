From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] azurite: enable strictDeps
Date: Sun, 27 Dec 2026 01:43:40 +0000
Message-ID: <607845.patch.3c745d0610f1@nixpkgs.nixlore.dev>
In-Reply-To: <607845@nixpkgs.nixlore.dev>
References: <607845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607845/commits/3c745d0610f10fc38586d2aa99b3114c947ff683
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index e3a09b343ba3..6dfb5df9ae04 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -32,6 +32,8 @@ buildNpmPackage (finalAttrs: {
     libsecret
   ];
 
+  strictDeps = true;
+
   # @vscode/vsce-sign's postinstall script fails on exotic architectures.
   # We ignore the scripts, and this does not change the output.
   npmFlags = [ "--ignore-scripts" ];
