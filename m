From: =?utf-8?q?Tomasz_Czy=C5=BC?= <tomasz.czyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailpile: 0.5.2 -> git-master-20170301
Date: Tue, 21 Feb 2017 21:28:40 +0000
Message-ID: <23058.patch.3e660a339630@nixpkgs.nixlore.dev>
In-Reply-To: <23058@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058/commits/3e660a339630619ebd4bd2e95838b14276cd8a25
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mailpile/default.nix          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
index 30943b094d5c..4a1f509ea5f3 100644
--- a/pkgs/applications/networking/mailreaders/mailpile/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailpile/default.nix
@@ -1,21 +1,26 @@
-{ stdenv, fetchgit, python2Packages, gnupg1orig, openssl }:
+{ stdenv, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
 
 python2Packages.buildPythonApplication rec {
   name = "mailpile-${version}";
-  version = "0.5.2";
+  version = "0.5.x-git-master-20170301";
 
-  src = fetchgit {
-    url = "https://github.com/mailpile/Mailpile";
-    rev = "refs/tags/${version}";
-    sha256 = "1d2b776x9134sv67pylfkvf1dd4vs5pvgrngpmshrsjgsib13dx5";
+  src = fetchFromGitHub {
+    owner = "mailpile";
+    repo = "Mailpile";
+    rev = "523c9719c12303b7926b59913599ce50b601bc3f";
+    sha256 = "15g8va96cdab60zr17ndm8f2jw7x7l97j4ssz19mcjm60vqni0ih";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace setup.py --replace "data_files.append((dir" "data_files.append(('lib/${python2Packages.python.libPrefix}/site-packages/' + dir"
     patchShebangs scripts
   '';
+  PBR_VERSION=version;
+
+  buildInputs = with python2Packages; [ pbr git ];
 
   propagatedBuildInputs = with python2Packages; [
+    cryptography
     pillow jinja2 spambayes python2Packages.lxml
     pgpdump gnupg1orig
   ];
