From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] oslo-messaging: 2.7.0 -> 3.0.0
Date: Fri, 11 Mar 2016 12:07:20 +0000
Message-ID: <13835.patch.16f6c5e7a461@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/16f6c5e7a461eecbb7ee2c1bedf6b4cdbbef8161
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6901e6412a9..1b270c336ad2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13646,11 +13646,11 @@ in modules // {
 
   oslo-messaging = buildPythonPackage rec {
     name = "oslo.messaging-${version}";
-    version = "2.7.0";
+    version = "3.0.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/oslo.messaging/${name}.tar.gz";
-      sha256 = "1af7l4ri3xfjcnjp2yhngz34h3ls00yyj1x8i64dxb86ryy43kd1";
+      sha256 = "0759687x1axvkny64fgsv28vz28c9wfq8j27giqyyjhwvk1jwgsn";
     };
 
     propagatedBuildInputs = with self; [
@@ -13662,7 +13662,7 @@ in modules // {
 
     buildInputs = with self; [
       oslotest mock mox3 subunit testtools testscenarios testrepository
-      fixtures oslosphinx
+      fixtures oslosphinx kafka
     ];
 
     preBuild = ''
