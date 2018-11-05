From: "Reuben D'Netto" <rdnetto@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humanize: loosen platform restriction to include OSX
Date: Mon, 05 Nov 2018 01:23:07 +0000
Message-ID: <49773.patch.91c9d5a00ae7@nixpkgs.nixlore.dev>
In-Reply-To: <49773@nixpkgs.nixlore.dev>
References: <49773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49773/commits/91c9d5a00ae7adaad7c1e5e5663b3d98d86d507f
X-GitHub-Login: rdnetto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/humanize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index 25c335c0016f..f1fac28dd939 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     homepage = https://github.com/jmoiron/humanize;
     license = licenses.mit;
     maintainers = with maintainers; [ ];
-    platforms = platforms.linux; # can only test on linux
+    platforms = platforms.unix;
   };
 
 }
