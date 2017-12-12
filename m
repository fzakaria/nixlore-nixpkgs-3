From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] keystoneclient: 1.8.1 -> 3.14.0
Date: Tue, 12 Dec 2017 15:17:59 +0000
Message-ID: <32602.patch.3d7d26981f2e@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/3d7d26981f2e9ca84b025fc8e3090076dacb9ac8
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keystoneclient/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/keystoneclient/default.nix b/pkgs/development/python-modules/keystoneclient/default.nix
index a856f4db793f..fd13b5367ed0 100644
--- a/pkgs/development/python-modules/keystoneclient/default.nix
+++ b/pkgs/development/python-modules/keystoneclient/default.nix
@@ -6,18 +6,18 @@
 , oslo-serialization, oslo-config, oslo-i18n, oslo-utils
 , Babel, prettytable, requests, six, iso8601, stevedore
 , netaddr, debtcollector, bandit, webob, mock, pycrypto
+, keystoneauth1
 }:
 
 buildPythonPackage rec {
   pname = "keystoneclient";
-  version = "1.8.1";
-  name = pname + "-" + version;
+  version = "3.14.0";
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-keystoneclient";
     rev = version;
-    sha256 = "0yayn1hb3mncqb0isy8vy6d519xya7mhf5pcbn60fzdqjrkj2prq";
+    sha256 = "01pc6mrh046idj2gd6jj5bf0cwwv5q6dc9pyfbvdhx29g1m4vag0";
   };
 
   PBR_VERSION = "${version}";
@@ -30,6 +30,7 @@ buildPythonPackage rec {
     oslo-serialization oslo-config oslo-i18n oslo-utils
     Babel prettytable requests six iso8601 stevedore
     netaddr debtcollector bandit webob mock pycrypto
+    keystoneauth1
   ];
 
   postPatch = ''
