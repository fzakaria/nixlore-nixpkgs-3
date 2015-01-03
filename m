From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fprint_demo: add package
Date: Sat, 03 Jan 2015 16:54:41 +0000
Message-ID: <5550.patch.006dceba1433@nixpkgs.nixlore.dev>
In-Reply-To: <5550@nixpkgs.nixlore.dev>
References: <5550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5550/commits/006dceba1433a5d88cd71a9101edf569a528cfc5
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fprint_demo/default.nix | 22 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/security/fprint_demo/default.nix

diff --git a/pkgs/tools/security/fprint_demo/default.nix b/pkgs/tools/security/fprint_demo/default.nix
new file mode 100644
index 000000000000..20413ca626c2
--- /dev/null
+++ b/pkgs/tools/security/fprint_demo/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchgit, autoreconfHook, pkgconfig, libfprint, gtk2 }:
+
+stdenv.mkDerivation rec {
+  name = "fprint_demo";
+
+  src = fetchgit {
+    url = "git://github.com/dsd/fprint_demo";
+    rev = "5d86c3f778bf97a29b73bdafbebd1970e560bfb0";
+    sha256 = "fe5bbf8d062fedd6fa796e50c5bd95fef49580eb0a890f78d6f55bd51cc94234";
+  };
+
+  buildInputs = [ libfprint gtk2 ];
+  nativeBuildInputs = [ pkgconfig autoreconfHook ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.freedesktop.org/wiki/Software/fprint/fprint_demo/";
+    description = "A simple GTK+ application to demonstrate and test libfprint's capabilities";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b01b6fae61b..103c7747f5f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1220,6 +1220,8 @@ let
 
   fprintd = callPackage ../tools/security/fprintd { };
 
+  fprint_demo = callPackage ../tools/security/fprint_demo { };
+
   freeipmi = callPackage ../tools/system/freeipmi {};
 
   freetalk = callPackage ../applications/networking/instant-messengers/freetalk {
