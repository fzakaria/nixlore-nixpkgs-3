From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.qtconsole: linux platforms only
Date: Sun, 18 Nov 2018 14:18:06 +0000
Message-ID: <50590.patch.1169a694e5fa@nixpkgs.nixlore.dev>
In-Reply-To: <50590@nixpkgs.nixlore.dev>
References: <50590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50590/commits/1169a694e5fadcfb0925b3044d49b1376e1c1630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtconsole/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index a2a4c99da2e9..ef322bd79804 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
     description = "Jupyter Qt console";
     homepage = http://jupyter.org/;
     license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux; # fails on Darwin
     maintainers = with lib.maintainers; [ fridh ];
   };
 }
