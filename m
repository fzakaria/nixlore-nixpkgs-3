From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kakounePlugins.kak-fzf: add ability to choose between fzf/skim
Date: Tue, 27 Aug 2019 22:39:36 +0000
Message-ID: <67593.patch.16e0743e6087@nixpkgs.nixlore.dev>
In-Reply-To: <67593@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593/commits/16e0743e60874e7218d8e210787ff00444a8dca7
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/kak-fzf.nix          | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
index 15a2aeeed40c..9877c72252be 100644
--- a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
+++ b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, fzf }:
+
+assert stdenv.lib.asserts.assertOneOf "fzf" fzf.pname [ "fzf" "skim" ];
+
 stdenv.mkDerivation {
   name = "kak-fzf";
   version = "2019-07-16";
@@ -9,6 +12,17 @@ stdenv.mkDerivation {
     sha256 = "18w90j3fpk2ddn68497s33n66aap8phw5636y1r7pqsa641zdxcv";
   };
 
+  configurePhase = ''
+    if [[ -x "${fzf}/bin/fzf" ]]; then
+      fzfImpl='${fzf}/bin/fzf'
+    else
+      fzfImpl='${fzf}/bin/sk'
+    fi
+
+    substituteInPlace rc/fzf.kak \
+      --replace \'fzf\' \'"$fzfImpl"\'
+  '';
+
   installPhase = ''
     mkdir -p $out/share/kak/autoload/plugins
     cp -r rc $out/share/kak/autoload/plugins/fzf
