From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] pythonPackages.mongoengine: init at 0.17.0
Date: Thu, 23 May 2019 22:12:34 +0000
Message-ID: <61977.patch.5e7b13f91753@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/5e7b13f91753ecace9fdbea4556db9a053e8ce2e
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mongoengine/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mongoengine/default.nix b/pkgs/development/python-modules/mongoengine/default.nix
index 9453bf160be0..8a2426b07cb2 100644
--- a/pkgs/development/python-modules/mongoengine/default.nix
+++ b/pkgs/development/python-modules/mongoengine/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage rec {
     blinker
   ];
 
+  propagatedBuildInputs = [
+    pymongo
+  ];
+
   doCheck = false;
 
   meta = with stdenv.lib; {
