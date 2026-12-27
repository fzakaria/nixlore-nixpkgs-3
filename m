From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fahrplan: fix build
Date: Sun, 27 Dec 2026 04:00:20 +0000
Message-ID: <607887.patch.a4824d73e3a3@nixpkgs.nixlore.dev>
In-Reply-To: <607887@nixpkgs.nixlore.dev>
References: <607887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607887/commits/a4824d73e3a370c0301a6075c601b5a30849e9e0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fa/fahrplan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
index 5d828a273ca0..c34ea64f7e62 100644
--- a/pkgs/by-name/fa/fahrplan/package.nix
+++ b/pkgs/by-name/fa/fahrplan/package.nix
@@ -19,6 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   dependencies = with python3.pkgs; [
     python-dateutil
     requests
