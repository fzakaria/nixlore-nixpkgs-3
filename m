From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cyberchef: add updateScript
Date: Sun, 27 Dec 2026 16:19:39 +0000
Message-ID: <608121.patch.fb395756b5c6@nixpkgs.nixlore.dev>
In-Reply-To: <608121@nixpkgs.nixlore.dev>
References: <608121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608121/commits/fb395756b5c6803a5f09e6d576270b85f06a1039
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cy/cyberchef/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index 445d078f246e..df62b99a20cb 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -4,6 +4,7 @@
   copyDesktopItems,
   fetchFromGitHub,
   makeDesktopItem,
+  nix-update-script,
   nodejs_24,
 }:
 
@@ -91,6 +92,8 @@ buildNpmPackage (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cyber Swiss Army Knife for encryption, encoding, compression and data analysis";
     homepage = "https://gchq.github.io/CyberChef";
