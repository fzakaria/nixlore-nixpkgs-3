From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lil-pwny: fix build
Date: Sun, 27 Dec 2026 04:02:28 +0000
Message-ID: <607892.patch.799c56ba1446@nixpkgs.nixlore.dev>
In-Reply-To: <607892@nixpkgs.nixlore.dev>
References: <607892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607892/commits/799c56ba1446f57e72c45f0dc037e2815c96c5f0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/lil-pwny/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lil-pwny/package.nix b/pkgs/by-name/li/lil-pwny/package.nix
index 619f04e27179..3cd6c0335266 100644
--- a/pkgs/by-name/li/lil-pwny/package.nix
+++ b/pkgs/by-name/li/lil-pwny/package.nix
@@ -18,6 +18,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ poetry-core ];
 
+  pythonRelaxDeps = [ "pycryptodome" ];
+
   dependencies = with python3.pkgs; [
     charset-normalizer
     colorama
