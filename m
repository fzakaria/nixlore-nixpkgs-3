From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qtawesome: fix platforms
Date: Sun, 18 Nov 2018 15:55:49 +0000
Message-ID: <50603.patch.53a7da5f87e8@nixpkgs.nixlore.dev>
In-Reply-To: <50603@nixpkgs.nixlore.dev>
References: <50603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50603/commits/53a7da5f87e81139e7c4e6573c89293c2e5f5c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtawesome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtawesome/default.nix b/pkgs/development/python-modules/qtawesome/default.nix
index d6576ad0acf3..1d5a6cdfda45 100644
--- a/pkgs/development/python-modules/qtawesome/default.nix
+++ b/pkgs/development/python-modules/qtawesome/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
     description = "Iconic fonts in PyQt and PySide applications";
     homepage = https://github.com/spyder-ide/qtawesome;
     license = licenses.mit;
-    platforms = lib.platforms.linux; # fails on Darwin
+    platforms = platforms.linux; # fails on Darwin
   };
 }
