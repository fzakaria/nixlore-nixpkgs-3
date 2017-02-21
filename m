From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailpile: fix build
Date: Tue, 21 Feb 2017 21:28:39 +0000
Message-ID: <23058.patch.d4152aad08ff@nixpkgs.nixlore.dev>
In-Reply-To: <23058@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058/commits/d4152aad08ff827414d582db62bb41fa98b293d3
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailpile/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index d210cca64fe8..30943b094d5c 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -1,21 +1,22 @@
-{ stdenv, fetchgit, python2Packages, gnupg1orig, makeWrapper, openssl }:
+{ stdenv, fetchgit, python2Packages, gnupg1orig, openssl }:
 
 python2Packages.buildPythonApplication rec {
   name = "mailpile-${version}";
   version = "0.5.2";
 
   src = fetchgit {
-    url = "git://github.com/mailpile/Mailpile";
+    url = "https://github.com/mailpile/Mailpile";
     rev = "refs/tags/${version}";
     sha256 = "1d2b776x9134sv67pylfkvf1dd4vs5pvgrngpmshrsjgsib13dx5";
   };
 
   patchPhase = ''
     substituteInPlace setup.py --replace "data_files.append((dir" "data_files.append(('lib/${python2Packages.python.libPrefix}/site-packages/' + dir"
+    patchShebangs scripts
   '';
 
   propagatedBuildInputs = with python2Packages; [
-    makeWrapper pillow jinja2 spambayes python2Packages.lxml
+    pillow jinja2 spambayes python2Packages.lxml
     pgpdump gnupg1orig
   ];
 
