From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-hub: 0.11.1 -> 1.0.0
Date: Thu, 26 Oct 2017 10:32:13 +0000
Message-ID: <30821.patch.de79bddf032b@nixpkgs.nixlore.dev>
In-Reply-To: <30821@nixpkgs.nixlore.dev>
References: <30821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30821/commits/de79bddf032b9b364f662c0c02362df20444a19e
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-hub/default.nix               | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-hub/default.nix b/pkgs/applications/version-management/git-and-tools/git-hub/default.nix
index 9ddcaea497de..4ec83af91607 100644
--- a/pkgs/applications/version-management/git-and-tools/git-hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-hub/default.nix
@@ -1,18 +1,21 @@
-{ stdenv, fetchFromGitHub, docutils, python2Packages }:
+{ stdenv, fetchFromGitHub, docutils, gitMinimal, python2Packages }:
 
 stdenv.mkDerivation rec {
   name = "git-hub-${version}";
-  version = "0.11.1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
-    sha256 = "15449bqk7nyvbpin5j2hg862cqa7hb4zxkmr8mkqm5hz2jxmxspa";
+    sha256 = "07756pidrm4cph3nm90z16imvnylvz3fw4369wrglbdr27filf3x";
     rev = "v${version}";
     repo = "git-hub";
     owner = "sociomantic-tsunami";
   };
 
   buildInputs = [ python2Packages.python ];
-  nativeBuildInputs = [ python2Packages.docutils ];
+  nativeBuildInputs = [
+    gitMinimal        # Used during build to generate Bash completion.
+    python2Packages.docutils
+  ];
 
   postPatch = ''
     substituteInPlace Makefile --replace rst2man rst2man.py
@@ -21,7 +24,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  installFlags = [ "prefix=$(out)" ];
+  installFlags = [ "prefix=$(out)" "sysconfdir=$(out)/etc" ];
 
   postInstall = ''
     # Remove inert ftdetect vim plugin and a README that's a man page subset:
