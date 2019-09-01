From: "Roland Freikamp" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litmus: init at 0.13
Date: Sun, 01 Sep 2019 21:51:21 +0000
Message-ID: <67908.patch.989f9234ea6b@nixpkgs.nixlore.dev>
In-Reply-To: <67908@nixpkgs.nixlore.dev>
References: <67908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67908/commits/989f9234ea6b26ee758a9e3e6c1f082d95fca8e7
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/litmus/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/tools/networking/litmus/default.nix

diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
new file mode 100644
index 000000000000..ea59c218a545
--- /dev/null
+++ b/pkgs/tools/networking/litmus/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, openssl }:
+
+stdenv.mkDerivation rec {
+  version = "0.13";
+  name = "litmus-${version}";
+
+  src = fetchurl {
+    url = http://webdav.org/neon/litmus/litmus-${version}.tar.gz;
+    sha256 = "09d615958121706444db67e09c40df5f753ccf1fa14846fdeb439298aa9ac3ff";
+  };
+    
+  buildInputs = [ openssl ];
+  configureFlags = [ "--with-ssl" ];
+  installFlags = [ "PREFIX=$(out)" ];
+  
+  meta = with stdenv.lib; {
+    description = "WebDAV server protocol compliance test suite";
+    long_description = ''litmus is a WebDAV server test suite, which aims to test whether a server is compliant with the WebDAV protocol as specified in RFC2518.'';
+    homepage = "http://webdav.org/neon/litmus/";
+    license = [ lib.licenses.gpl2 ];
+    platforms = [ platforms.unix ];
+    maintainers = [ maintainers.rkoe ];
+  };
+}
