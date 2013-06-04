From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Added imapfilter
Date: Tue, 04 Jun 2013 18:55:46 +0000
Message-ID: <590.patch.ea642c1dadb0@nixpkgs.nixlore.dev>
In-Reply-To: <590@nixpkgs.nixlore.dev>
References: <590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590/commits/ea642c1dadb07af4c4045bb46a1c81437f573925
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/imapfilter.nix         | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/imapfilter.nix

diff --git a/pkgs/applications/networking/mailreaders/imapfilter.nix b/pkgs/applications/networking/mailreaders/imapfilter.nix
new file mode 100644
index 000000000000..821de027d284
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/imapfilter.nix
@@ -0,0 +1,15 @@
+{ stdenv, fetchurl, openssl, lua, pcre }:
+
+stdenv.mkDerivation rec {
+  name = "imapfilter-2.5.4";
+  
+  src = fetchurl {
+    url = "https://github.com/lefcha/imapfilter/archive/v2.5.4.tar.gz";
+    sha256 = "e5a9ee0e57e16d02ff2cbb37b67202a514121d2eb7fc63863174644ca8248769";
+  };
+
+  makeFlagsArray = "PREFIX=$(out)";
+  
+  propagatedBuildInputs = [ openssl pcre lua ];
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46441fc2ea99..7e5cfaf35784 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7727,6 +7727,10 @@ let
 
   msmtp = callPackage ../applications/networking/msmtp { };
 
+  imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix { 
+    lua = lua5;
+ };
+
   mupdf = callPackage ../applications/misc/mupdf { };
 
   mypaint = callPackage ../applications/graphics/mypaint { };
