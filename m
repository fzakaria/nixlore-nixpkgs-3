From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added comment
Date: Thu, 11 Jun 2015 14:15:37 +0000
Message-ID: <8287.patch.db67f495ecc5@nixpkgs.nixlore.dev>
In-Reply-To: <8287@nixpkgs.nixlore.dev>
References: <8287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8287/commits/db67f495ecc52d8717160839883ea251ff68e801
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dfaca934b2b..3c72d8c43959 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15791,6 +15791,8 @@ let
       ++ optional isPy26 ordereddict
       ++ optional (isPy26 || isPy27 || isPyPy) futures;
 
+    # Some of the tests fail on darwin with `error: AF_UNIX path too long'
+    # because of the *long* pathnames in the /nix/store
     patchPhase = optionalString stdenv.isDarwin ''
       sed -i -e "s|test_create_ssl_unix_connection|skip_test_create_ssl_unix_connection|" tests/test_events.py
       sed -i -e "s|test_create_unix_connection|skip_test_create_unix_connection|" tests/test_events.py
