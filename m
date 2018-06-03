From: "Notkea" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add missing build dep for python-dateutil
Date: Sun, 03 Jun 2018 12:48:04 +0000
Message-ID: <41413.patch.a5195f5b97b9@nixpkgs.nixlore.dev>
In-Reply-To: <41413@nixpkgs.nixlore.dev>
References: <41413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41413/commits/a5195f5b97b933b5e8788e8b2eeb5a8d97f5405f
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateutil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
index 6a6723b23455..14577b5402c7 100644
--- a/pkgs/development/python-modules/dateutil/default.nix
+++ b/pkgs/development/python-modules/dateutil/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "e27001de32f627c22380a688bcc43ce83504a7bc5da472209b4c70f02829f0b8";
   };
 
-  propagatedBuildInputs = [ six ];
+  propagatedBuildInputs = [ six setuptools_scm ];
 
   meta = with stdenv.lib; {
     description = "Powerful extensions to the standard datetime module";
