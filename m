From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] theharvester: init at 2.7
Date: Wed, 18 Oct 2017 15:05:55 +0000
Message-ID: <30542.patch.374837735be1@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542/commits/374837735be15b1257caca11d4e8e1ef71f79ac7
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/theharvester/default.nix | 42 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/theharvester/default.nix

diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
new file mode 100644
index 000000000000..2a74d3409d36
--- /dev/null
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub, python2 }:
+
+python2.pkgs.buildPythonApplication rec {
+  name = "theharvester-${version}";
+  version = "2.7";
+
+  src = fetchFromGitHub {
+    owner = "laramies";
+    repo = "theHarvester";
+    rev = version;
+    sha256 = "0a8k6mdlprz4ahx8kmcadgd0fma1cbpc1ssb9la03y1rgkflq91s";
+  };
+
+  format = "other";
+
+  propagatedBuildInputs = with python2.pkgs; [ requests ];
+
+  postPatch = ''
+    mv lib theharvester_lib
+    for f in theHarvester.py theharvester_lib/*; do
+      substituteInPlace $f \
+        --replace 'from lib' 'from theharvester_lib'
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD theHarvester.py $out/bin/theharvester
+    install -vd $out/${python2.sitePackages}/
+    cp -R theharvester_lib discovery myparser.py $out/${python2.sitePackages}
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "E-mails, subdomains and names Harvester";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = [ maintainers.globin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34fff7b8f6e0..cb0051b30b6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4631,6 +4631,8 @@ with pkgs;
 
   thefuck = callPackage ../tools/misc/thefuck { };
 
+  theharvester = callPackage ../tools/security/theharvester { };
+
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
