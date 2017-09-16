From: "CarlOlson" <CarlOlson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: init at version 17.9.10.82
Date: Sat, 16 Sep 2017 18:41:01 +0000
Message-ID: <29478.patch.2946d9f64d7e@nixpkgs.nixlore.dev>
In-Reply-To: <29478@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478/commits/2946d9f64d7ea9dfec6df94cc2cc81f5d72b7e92
X-GitHub-Login: CarlOlson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/roswell/default.nix            | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/tools/misc/roswell/default.nix

diff --git a/pkgs/development/tools/misc/roswell/default.nix b/pkgs/development/tools/misc/roswell/default.nix
new file mode 100644
index 000000000000..5312075bedae
--- /dev/null
+++ b/pkgs/development/tools/misc/roswell/default.nix
@@ -0,0 +1,62 @@
+{ autoconf
+, automake
+, bash
+, buildFHSUserEnv
+, curl
+, fetchFromGitHub
+, stdenv
+, writeTextFile
+}:
+
+let
+  product = "roswell";
+  version = "17.9.10.82";
+
+  roswell = stdenv.mkDerivation rec {
+    name = "${product}-${version}";
+
+    src = fetchFromGitHub {
+      owner = product;
+      repo = product;
+      rev = "v${version}";
+      sha256 = "1064lj5hy70j7nkf46h7pg5yvksgaj3k9aha7gp09hd826857q4m";
+    };
+
+    preConfigure = ''
+      sh bootstrap
+    '';
+
+    buildInputs = [ curl ];
+
+    nativeBuildInputs = [ autoconf automake ];
+
+    meta = with stdenv.lib; {
+      homepage = https://github.com/roswell/roswell;
+      description = "Lisp installer and launcher for major environments that just works";
+      license = licenses.mit;
+      platforms = platforms.all;
+    };
+  };
+
+  fhsEnv = buildFHSUserEnv {
+    name = "${product}-${version}-fhs-env";
+
+    targetPkgs = pkgs: (with pkgs; [ bash gnumake stdenv.cc ]);
+  };
+
+in
+  if !stdenv.isDarwin then
+    writeTextFile {
+      name = "${product}-${version}";
+
+      executable = true;
+
+      destination = "/bin/ros";
+
+      text = ''
+        #!${fhsEnv}/bin/${fhsEnv.name}
+        ${roswell}/bin/ros $@
+      '';
+    }
+  else
+    roswell
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aefc3f1443d..3c22c02083fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7380,6 +7380,8 @@ with pkgs;
 
   rolespec = callPackage ../development/tools/misc/rolespec { };
 
+  roswell = callPackage ../development/tools/misc/roswell { };
+
   rr = callPackage ../development/tools/analysis/rr { };
 
   saleae-logic = callPackage ../development/tools/misc/saleae-logic { };
