From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] notmuch: remove doxygen and shpinx deps
Date: Tue, 07 Apr 2020 14:03:57 +0000
Message-ID: <84610.patch.9664d5b07ab4@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610/commits/9664d5b07ab4ab27db900a3d2921c12f88058a69
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API docs are not installed even with them available during build.
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 30e660063fae..570640283cd2 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkgconfig
-    doxygen                   # (optional) api docs
-    pythonPackages.sphinx     # (optional) documentation -> doc/INSTALL
     texinfo                   # (optional) documentation -> doc/INSTALL
   ] ++ optional withEmacs [ emacs ];
 
