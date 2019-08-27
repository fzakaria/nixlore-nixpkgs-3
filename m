From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kakounePlugins.kak-powerline: substitute full path to git binary
Date: Tue, 27 Aug 2019 22:39:37 +0000
Message-ID: <67593.patch.df934ae94a9e@nixpkgs.nixlore.dev>
In-Reply-To: <67593@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593/commits/df934ae94a9e1b2ae938f3a78e14387b6b4c344c
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/kakoune/plugins/kak-powerline.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix b/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix
index a309794f3a5b..76af06504ea3 100644
--- a/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix
+++ b/pkgs/applications/editors/kakoune/plugins/kak-powerline.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, git, fetchFromGitHub }:
 stdenv.mkDerivation {
   name = "kak-powerline";
   version = "2019-07-23";
@@ -9,6 +9,11 @@ stdenv.mkDerivation {
     sha256 = "1480wp2jc7c84z1wqmpf09lzny6kbnbhiiym2ffaddxrd4ns9i6z";
   };
 
+  configurePhase = ''
+    substituteInPlace rc/modules/git.kak \
+      --replace \'git\' \'${git}/bin/git\'
+  '';
+
   installPhase = ''
     mkdir -p $out/share/kak/autoload/plugins
     cp -r rc $out/share/kak/autoload/plugins/powerline
