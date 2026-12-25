From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cai: fix build
Date: Fri, 25 Dec 2026 17:54:30 +0000
Message-ID: <607321.patch.fd8fd574b9b5@nixpkgs.nixlore.dev>
In-Reply-To: <607321@nixpkgs.nixlore.dev>
References: <607321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607321/commits/fd8fd574b9b5c49bf5cd2a626bad8eb9159d3921
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/cai/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cai/package.nix b/pkgs/by-name/ca/cai/package.nix
index b4ed981e47fe..a8ab3aea834e 100644
--- a/pkgs/by-name/ca/cai/package.nix
+++ b/pkgs/by-name/ca/cai/package.nix
@@ -19,6 +19,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   version = "1.1.5-unstable-2026-06-05";
   pyproject = true;
 
+  dontCheckPythonMetadata = true;
+
   src = fetchFromGitHub {
     owner = "aliasrobotics";
     repo = "cai";
