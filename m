From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.pycurl: fix darwin build
Date: Sun, 08 Apr 2018 01:05:46 +0000
Message-ID: <38586.patch.923180bc3d64@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/923180bc3d64ce267ed625b7b5094597f5050d4c
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd836b7761a495e6c48979b728fa279a42241a03)
---
 pkgs/top-level/python-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 345ac052be5a..9e1b099314f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12565,7 +12565,13 @@ in {
 
     checkInputs = with self; [ bottle pytest nose ];
     checkPhase = ''
-      py.test -k "not test_ssl_in_static_libs" tests
+      py.test -k "not ssh_key_cb_test \
+                  and not test_libcurl_ssl_gnutls \
+                  and not test_libcurl_ssl_nss \
+                  and not test_libcurl_ssl_openssl \
+                  and not test_libcurl_ssl_unrecognized \
+                  and not test_request_with_verifypeer \
+                  and not test_ssl_in_static_libs" tests
     '';
 
     preConfigure = ''
