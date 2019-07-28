From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-fever-api: Init at 2.2.0
Date: Sun, 28 Jul 2019 22:43:00 +0000
Message-ID: <65532.patch.ec34d6d13e26@nixpkgs.nixlore.dev>
In-Reply-To: <65532@nixpkgs.nixlore.dev>
References: <65532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65532/commits/ec34d6d13e267e7c5db69ebb0ef8ed8172a3d401
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tt-rss/plugin-fever-api/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++-
 2 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/tt-rss/plugin-fever-api/default.nix

diff --git a/pkgs/servers/tt-rss/plugin-fever-api/default.nix b/pkgs/servers/tt-rss/plugin-fever-api/default.nix
new file mode 100644
index 000000000000..a6c11fa7cbca
--- /dev/null
+++ b/pkgs/servers/tt-rss/plugin-fever-api/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, fetchpatch, ... }: stdenv.mkDerivation rec {
+  pname = "tt-rss-plugin-fever-api";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "DigitalDJ";
+    repo = "tinytinyrss-fever-plugin";
+    rev = version;
+    sha256 = "000ys6r6a90x1v6fjyb86b0aab6j7g2d29w8d5sccyv895m4x8r1";
+  };
+
+  installPhase = ''
+    mkdir -p $out/fever
+    cp *.php $out/fever
+  '';
+
+  meta = with stdenv.lib; {
+    description = "TT-RSS Fever API Plugin";
+    license = licenses.gpl3;
+    homepage = "https://github.com/DigitalDJ/tinytinyrss-fever-plugin";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ajs124 das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a03f722c971..c1d76a9e8c20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14979,9 +14979,10 @@ in
   torque = callPackage ../servers/computing/torque { };
 
   tt-rss = callPackage ../servers/tt-rss { };
+  tt-rss-plugin-auth-ldap = callPackage ../servers/tt-rss/plugin-auth-ldap { };
+  tt-rss-plugin-fever-api = callPackage ../servers/tt-rss/plugin-fever-api { };
   tt-rss-plugin-ff-instagram = callPackage ../servers/tt-rss/plugin-ff-instagram { };
   tt-rss-plugin-tumblr-gdpr = callPackage ../servers/tt-rss/plugin-tumblr-gdpr { };
-  tt-rss-plugin-auth-ldap = callPackage ../servers/tt-rss/plugin-auth-ldap { };
   tt-rss-theme-feedly = callPackage ../servers/tt-rss/theme-feedly { };
 
   searx = callPackage ../servers/web-apps/searx { };
