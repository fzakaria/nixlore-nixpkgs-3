From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keras: depend on tensorflow
Date: Tue, 07 Mar 2017 14:06:50 +0000
Message-ID: <23595.patch.987fce98b77a@nixpkgs.nixlore.dev>
In-Reply-To: <23595@nixpkgs.nixlore.dev>
References: <23595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23595/commits/987fce98b77aec73a6fbd273bf99c94c2e834fbb
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 65c72ca98314..f1e56638f0b9 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -7,10 +7,13 @@
 , pytest_xdist
 , six
 , Theano
+, tensorflow ? null
+, tensorflowWithCuda ? null
 , pyyaml
 }:
 
-buildPythonPackage rec {
+let tf = if tensorflowWithCuda != null then tensorflowWithCuda else tensorflow;
+in buildPythonPackage rec {
   pname = "Keras";
   version = "1.2.2";
   name = "${pname}-${version}";
@@ -28,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    six Theano pyyaml
+    six Theano pyyaml tf
   ];
 
   # Couldn't get tests working
