From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linearmouse: fix broken code signature
Date: Wed, 09 Dec 2026 15:27:02 +0000
Message-ID: <599877.patch.970caff26663@nixpkgs.nixlore.dev>
In-Reply-To: <599877@nixpkgs.nixlore.dev>
References: <599877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599877/commits/970caff266634741f8cba640481efe61b9f679e0
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's now a default _7zz unpack hook that passes -sns- -snld.

Using it fixes the bundle signature invalidation by caused by 7zz
extracting xattrs as regular "file:xattr" files.
---
 pkgs/by-name/li/linearmouse/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
index 6def39908c86..4062ca9bb7eb 100644
--- a/pkgs/by-name/li/linearmouse/package.nix
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -19,7 +19,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # linearmouse is apfs for some reason and undmg doesnt support that lol
   nativeBuildInputs = [ _7zz ];
-  unpackCmd = "7zz x $curSrc";
   sourceRoot = "LinearMouse.app";
 
   dontPatch = true;
