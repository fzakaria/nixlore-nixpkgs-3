From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] firefox: Update from 35.0 -> 35.0.1
Date: Tue, 10 Mar 2015 04:57:02 +0000
Message-ID: <6736.patch.51cc523a2a00@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/51cc523a2a00f6eb5e449bde7af94dc87c3ac48f
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 934ea63e8f210f8ed4b13f4e904273567a1f72d3)
---
 pkgs/applications/networking/browsers/firefox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/default.nix b/pkgs/applications/networking/browsers/firefox/default.nix
index fe3a48fc1e18..a0dca1e0768f 100644
--- a/pkgs/applications/networking/browsers/firefox/default.nix
+++ b/pkgs/applications/networking/browsers/firefox/default.nix
@@ -15,14 +15,14 @@
 
 assert stdenv.gcc ? libc && stdenv.gcc.libc != null;
 
-let version = "35.0"; in
+let version = "35.0.1"; in
 
 stdenv.mkDerivation rec {
   name = "firefox-${version}";
 
   src = fetchurl {
     url = "http://ftp.mozilla.org/pub/mozilla.org/firefox/releases/${version}/source/firefox-${version}.source.tar.bz2";
-    sha1 = "52f310f08ab5a52cd9d9be00016f0872a5e81774";
+    sha1 = "cf256ee1491ee502eb4432ade5a879104ebceede";
   };
 
   buildInputs =
