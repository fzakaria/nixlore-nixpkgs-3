From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh2md: fix build
Date: Sun, 27 Dec 2026 04:03:35 +0000
Message-ID: <607897.patch.d63f75dc9050@nixpkgs.nixlore.dev>
In-Reply-To: <607897@nixpkgs.nixlore.dev>
References: <607897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607897/commits/d63f75dc9050e8d3a28df944aa458b2842b89dc5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gh/gh2md/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gh/gh2md/package.nix b/pkgs/by-name/gh/gh2md/package.nix
index 6bdb65727774..ba2f58c0a724 100644
--- a/pkgs/by-name/gh/gh2md/package.nix
+++ b/pkgs/by-name/gh/gh2md/package.nix
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   dependencies = with python3Packages; [
     six
     requests
