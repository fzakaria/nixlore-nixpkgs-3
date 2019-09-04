From: "Roland Freikamp" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litmus: init at 0.13
Date: Wed, 04 Sep 2019 18:48:25 +0000
Message-ID: <68118.patch.9bd1ad095ecc@nixpkgs.nixlore.dev>
In-Reply-To: <68118@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118/commits/9bd1ad095ecc45bde85c06413a354b67586333e5
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/litmus/default.nix | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/tools/networking/litmus/default.nix

diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
new file mode 100644
index 000000000000..f1b8a2c1ce49
--- /dev/null
+++ b/pkgs/tools/networking/litmus/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, openssl }:
+
+stdenv.mkDerivation rec {
+  version = "0.13";
+  name = "litmus-${version}";
+
+  src = fetchurl {
+    url = "http://webdav.org/neon/litmus/${name}.tar.gz";
+    sha256 = "09d615958121706444db67e09c40df5f753ccf1fa14846fdeb439298aa9ac3ff";
+  };
+
+  buildInputs = [ openssl ];
+  configureFlags = [ "--with-ssl" ];
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "WebDAV server protocol compliance test suite";
+    long_description = ''
+      litmus is a WebDAV server test suite, which aims to test whether a server
+      is compliant with the WebDAV protocol as specified in RFC2518.
+    '';
+    homepage = "http://webdav.org/neon/litmus/";
+    license = [ lib.licenses.gpl2 lib.licenses.lgpl2 ];
+    platforms = platforms.unix;
+    maintainers = [ maintainers.rkoe ];
+  };
+}
