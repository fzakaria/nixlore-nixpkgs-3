From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: mark as insecure
Date: Wed, 23 Dec 2026 15:39:42 +0000
Message-ID: <606521.patch.ad11ffb2e0c3@nixpkgs.nixlore.dev>
In-Reply-To: <606521@nixpkgs.nixlore.dev>
References: <606521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606521/commits/ad11ffb2e0c34d2ab57f2c7b4343e5e6c06942b6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/606457#issuecomment-7998593054 for context.
---
 pkgs/by-name/la/lasuite-docs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 6584ead2daa5..4b3ab29cc8f0 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -177,5 +177,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ];
     mainProgram = "docs";
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [ "CVE-2026-156297" ];
   };
 })
