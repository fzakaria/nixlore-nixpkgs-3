From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hashcash from http://hashcash.org
Date: Fri, 14 Dec 2018 16:13:48 +0000
Message-ID: <52075.patch.ad0d03283bc3@nixpkgs.nixlore.dev>
In-Reply-To: <52075@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075/commits/ad0d03283bc3ed23bf4cf7421bf746a4358fc7c0
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/hashcash/default.nix | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/tools/security/hashcash/default.nix

diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
new file mode 100644
index 000000000000..5c63845a584a
--- /dev/null
+++ b/pkgs/tools/security/hashcash/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "hashcash-${version}";
+  version = "1.22";
+
+  buildInputs = [ openssl ]; 
+
+  src = fetchurl {
+      url = "http://www.hashcash.org/source/hashcash-1.22.tgz";
+      sha256 = "15kqaimwb2y8wvzpn73021bvay9mz1gqqfc40gk4hj6f84nz34h1";
+  };
+ 
+  makeFlags = "generic-openssl LIBCRYPTO=-lcrypto";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man1  
+    install -m 0755 hashcash $out/bin
+    install -m 0755 sha1 $out/bin
+    install -m 0444 hashcash.1 $out/share/man/man1
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Hashcash is a proof-of-work algorithm, which has been used as a denial-of-service counter measure technique in a number of systems.";
+    homepage = http://hashcash.org;
+    license = licenses.gpl2;
+  };
+}
