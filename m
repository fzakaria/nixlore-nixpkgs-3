From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rundeck: init at version 2.6.2
Date: Fri, 22 Jan 2016 13:20:02 +0000
Message-ID: <12544.patch.2afdd5f76cb6@nixpkgs.nixlore.dev>
In-Reply-To: <12544@nixpkgs.nixlore.dev>
References: <12544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12544/commits/2afdd5f76cb69356d1508814b2cb13b645b50b35
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/rundeck/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/servers/rundeck/default.nix

diff --git a/pkgs/servers/rundeck/default.nix b/pkgs/servers/rundeck/default.nix
new file mode 100644
index 000000000000..cb47070e83dd
--- /dev/null
+++ b/pkgs/servers/rundeck/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "rundeck-${version}";
+  version = "2.6.2";
+
+  src = fetchurl {
+    url = "http://dl.bintray.com/rundeck/rundeck-maven/rundeck-launcher-${version}.jar";
+    sha256 = "1vcj00zwkjqk62b7ikm538s5y08w7y68l0czx8pa2yv0v9s3wx42";
+  };
+  meta = with stdenv.lib; {
+    description = "Job scheduler and runbook automation";
+    homepage = http://rundeck.org;
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ ];
+  };
+
+  buildCommand = "ln -s $src $out";
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92fd1d49a661..533324b713ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8350,6 +8350,8 @@ let
     inherit (vamp) vampSDK;
   };
 
+  rundeck = callPackage ../servers/rundeck { };
+
   sad = callPackage ../applications/science/logic/sad { };
 
   sbc = callPackage ../development/libraries/sbc { };
