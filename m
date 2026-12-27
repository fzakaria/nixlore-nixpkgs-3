From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flask-admin: disable failing test
Date: Sun, 27 Dec 2026 04:52:55 +0000
Message-ID: <607917.patch.055dfbd0d8e0@nixpkgs.nixlore.dev>
In-Reply-To: <607917@nixpkgs.nixlore.dev>
References: <607917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607917/commits/055dfbd0d8e09ba0bda5f1c1d5fec434791c9854
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails due to an sqlalchemy update, presumably beyond upstream
flask-admin.
---
 pkgs/development/python-modules/flask-admin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index e6c8cfbd70b2..6aec97699f1e 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -119,6 +119,10 @@ buildPythonPackage rec {
     ];
   };
 
+  disabledTests = [
+    # upstream fixture is incompatible with SQLAlchemy 2.1 (sqlite URI warnings)
+    "test_different_bind_joins"
+  ];
   nativeCheckInputs = [
     beautifulsoup4
     moto
