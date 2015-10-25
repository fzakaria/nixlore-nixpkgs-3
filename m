From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: cryptography: add needed inputs and fix darwin builtools check
Date: Sun, 25 Oct 2015 07:32:38 +0000
Message-ID: <10594.patch.e36425ef7a87@nixpkgs.nixlore.dev>
In-Reply-To: <10594@nixpkgs.nixlore.dev>
References: <10594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10594/commits/e36425ef7a87510e6cab4f2fb27ea8566adef4fa
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83ffd686e8e0..d8b3cd0aad3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2430,8 +2430,15 @@ let
       sha256 = "1jmcidddbbgdavvnvjjc0pda4b9a5i9idsivchn69pqxx68x8k6n";
     };
 
+    # Skip compiler check on Darwin
+    prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
+      substituteInPlace setup.py --replace 'if cc_is_available()' 'if True';
+    '';
+
     buildInputs = [ pkgs.openssl self.pretend self.cryptography_vectors
-                    self.iso8601 self.pyasn1 self.pytest self.py ];
+                    self.iso8601 self.pyasn1 self.pytest self.py ]
+     ++ stdenv.lib.optionals stdenv.isDarwin [
+                    pkgs.darwin.apple_sdk.frameworks.Security ];
     propagatedBuildInputs = [ self.six self.idna self.ipaddress self.pyasn1 ]
      ++ optional (!isPyPy) self.cffi
      ++ optional (pythonOlder "3.4") self.enum34;
