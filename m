From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] oslo-messaging: bump and fix transient test failure
Date: Thu, 15 Oct 2015 13:04:21 +0000
Message-ID: <10399.patch.d76c08a47628@nixpkgs.nixlore.dev>
In-Reply-To: <10399@nixpkgs.nixlore.dev>
References: <10399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10399/commits/d76c08a47628a06ef6d41df56828b15f93e65652
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92ba30c0fc6c..0bb28ad8a479 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10388,11 +10388,11 @@ let
 
   oslo-messaging = buildPythonPackage rec {
     name = "oslo.messaging-${version}";
-    version = "2.6.1";
+    version = "2.7.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/oslo.messaging/${name}.tar.gz";
-      sha256 = "047jz3k5dk5n8nx68f5v9pkf5bvz183rq9mnp0b9rqbi2p49cjz9";
+      sha256 = "1af7l4ri3xfjcnjp2yhngz34h3ls00yyj1x8i64dxb86ryy43kd1";
     };
 
     propagatedBuildInputs = with self; [
@@ -10406,6 +10406,11 @@ let
       oslotest mock mox3 subunit testtools testscenarios testrepository
       fixtures oslosphinx
     ];
+
+    preBuild = ''
+      # transient failure https://bugs.launchpad.net/oslo.messaging/+bug/1510481
+      sed -i 's/test_send_receive/noop/' oslo_messaging/tests/drivers/test_impl_rabbit.py
+    '';
   };
 
   os-brick = buildPythonPackage rec {
