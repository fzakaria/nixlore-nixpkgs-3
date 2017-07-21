From: "Glenn Searby" <glenn.searby@cse.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Disabled tests (since there don't seem to be any).
Date: Fri, 21 Jul 2017 13:30:37 +0000
Message-ID: <27544.patch.12855b3d17d1@nixpkgs.nixlore.dev>
In-Reply-To: <27544@nixpkgs.nixlore.dev>
References: <27544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27544/commits/12855b3d17d1cf3303538212da22aad8538527a6
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linode-api/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
index e754bf5d4a7c..a89596828f6a 100644
--- a/pkgs/development/python-modules/linode-api/default.nix
+++ b/pkgs/development/python-modules/linode-api/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "linode-api";
-  version = "4.1.1b2";
+  version = "4.1.1b2"; # NOTE: this is a beta, and the API may change in future versions.
   name = "${pname}-${version}";
 
   disabled = (pythonOlder "2.7");
@@ -22,6 +22,8 @@ buildPythonPackage rec {
     sed -i -e '/"enum34",/d' setup.py
   '');
 
+  doCheck = false; # This library does not have any tests at this point.
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "1lfqsll3wv1wzn98ymmcbw0yawj8ab3mxniws6kaxf99jd4a0xp4";
