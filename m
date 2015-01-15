From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package pshs-0.2.5
Date: Thu, 15 Jan 2015 03:46:12 +0000
Message-ID: <5780.patch.f9a5ad039bec@nixpkgs.nixlore.dev>
In-Reply-To: <5780@nixpkgs.nixlore.dev>
References: <5780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5780/commits/f9a5ad039becc021110db09f8f5daeee400dc907
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement blog post:
http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/licenses/
---
 pkgs/servers/http/pshs/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/http/pshs/default.nix

diff --git a/pkgs/servers/http/pshs/default.nix b/pkgs/servers/http/pshs/default.nix
new file mode 100644
index 000000000000..2977aa819fd0
--- /dev/null
+++ b/pkgs/servers/http/pshs/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, pkgconfig, libevent, file, qrencode }:
+
+let
+  version = "0.2.5";
+in stdenv.mkDerivation {
+  name = "pshs-${version}";
+
+  src = fetchurl {
+    url = "https://www.bitbucket.org/mgorny/pshs/downloads/pshs-${version}.tar.bz2";
+    sha256 = "1lbybww9b74a9ssrii15w6qby0d66j367kara7kmfhakpv8jsvyh";
+  };
+
+  buildInputs = [ pkgconfig libevent file qrencode ];
+
+  # TODO: enable ssl once dependencies
+  # (libssl libcrypto libevent >= 2.1 libevent_openssl) can be met
+  configureFlags = "--disable-ssl";
+
+  meta = {
+    description = "Pretty small HTTP server - a command-line tool to share files";
+    homepage = "https://bitbucket.org/mgorny/pshs/";
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = [ stdenv.lib.maintainers.eduarrrd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0cb0c8901ca..8d8b18627a63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7837,6 +7837,8 @@ let
 
   postfix = postfix211;
 
+  pshs = callPackage ../servers/http/pshs { };
+
   pulseaudio = callPackage ../servers/pulseaudio {
     gconf = gnome.GConf;
     # The following are disabled in the default build, because if this
