From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] dnsrecon: init at 0.8.9+git20170501
Date: Wed, 18 Oct 2017 15:05:48 +0000
Message-ID: <30542.patch.8b3ef95be6f9@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542/commits/8b3ef95be6f9bb40d1eba02c62f12b6f8053c8e5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dnsrecon/default.nix | 42 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/dnsrecon/default.nix

diff --git a/pkgs/tools/security/dnsrecon/default.nix b/pkgs/tools/security/dnsrecon/default.nix
new file mode 100644
index 000000000000..b48f63d674fb
--- /dev/null
+++ b/pkgs/tools/security/dnsrecon/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub, python2 }:
+
+python2.pkgs.buildPythonApplication rec {
+  name = "dnsrecon-${version}";
+  version = "0.8.9+git20170501";
+
+  src = fetchFromGitHub {
+    owner = "darkoperator";
+    repo = "dnsrecon";
+    rev = "c96739859cc25177df0a9a3a3b7bdcfe62d87394";
+    sha256 = "0xs38yqlghqv9qhzzky15ljis7753lzm9bjqyqfn9vwb20czbc48";
+  };
+
+  format = "other";
+
+  pythonPath = with python2.pkgs; [
+    dns netaddr
+  ];
+
+  postPatch = ''
+    substituteInPlace dnsrecon.py \
+      --replace namelist.txt "../share/namelist.txt"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD dnsrecon.py $out/bin/dnsrecon
+    install -vD namelist.txt -t $out/share
+    install -vd $out/${python2.sitePackages}/
+    cp -R lib $out/${python2.sitePackages}
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "DNS Enumeration Script";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = [ maintainers.globin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9a3674ee6c1..7a9bd99f1c56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1748,6 +1748,8 @@ with pkgs;
 
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
+  dnsrecon = callPackage ../tools/security/dnsrecon { };
+
   docbook2odf = callPackage ../tools/typesetting/docbook2odf {
     inherit (perlPackages) PerlMagick;
   };
