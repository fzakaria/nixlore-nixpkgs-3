From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ospd-openvas: fix build
Date: Sun, 27 Dec 2026 04:01:52 +0000
Message-ID: <607890.patch.64ef7ba76745@nixpkgs.nixlore.dev>
In-Reply-To: <607890@nixpkgs.nixlore.dev>
References: <607890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607890/commits/64ef7ba76745c30d91264aaf071f53d337e2be63
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/os/ospd-openvas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/os/ospd-openvas/package.nix b/pkgs/by-name/os/ospd-openvas/package.nix
index 39af6391abf5..30496362c243 100644
--- a/pkgs/by-name/os/ospd-openvas/package.nix
+++ b/pkgs/by-name/os/ospd-openvas/package.nix
@@ -18,6 +18,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "defusedxml"
+    "deprecated"
     "lxml"
     "packaging"
     "psutil"
