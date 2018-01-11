From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] afew: don't set LD_LIBRARY_PATH
Date: Thu, 11 Jan 2018 23:30:54 +0000
Message-ID: <33758.patch.22ac95386b84@nixpkgs.nixlore.dev>
In-Reply-To: <33758@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758/commits/22ac95386b8426d6e7e96dc09160c981b31ef9c8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the library is already hardcoded pythonPackages.notmuch's globals.py
---
 pkgs/applications/networking/mailreaders/afew/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/afew/default.nix b/pkgs/applications/networking/mailreaders/afew/default.nix
index 3bfd3bdd744f..7fbdf0f6a64c 100644
--- a/pkgs/applications/networking/mailreaders/afew/default.nix
+++ b/pkgs/applications/networking/mailreaders/afew/default.nix
@@ -19,11 +19,6 @@ pythonPackages.buildPythonApplication rec {
     ''--prefix PATH ':' "${notmuch}/bin"''
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/afew \
-      --prefix LD_LIBRARY_PATH : ${notmuch}/lib
-  '';
-
   meta = with stdenv.lib; {
     homepage = https://github.com/afewmail/afew;
     description = "An initial tagging script for notmuch mail";
