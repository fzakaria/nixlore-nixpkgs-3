From: "Olegs Jeremejevs" <olegs@jeremejevs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add subl symlink for Sublime Text 3
Date: Sun, 12 Mar 2017 21:43:56 +0000
Message-ID: <23815.patch.17f8adcbcd77@nixpkgs.nixlore.dev>
In-Reply-To: <23815@nixpkgs.nixlore.dev>
References: <23815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23815/commits/17f8adcbcd771f3317b67d69a6bd4059b7bfc9d7
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sublime3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/sublime3/default.nix b/pkgs/applications/editors/sublime3/default.nix
index f900a4e9147c..8912aca0711d 100644
--- a/pkgs/applications/editors/sublime3/default.nix
+++ b/pkgs/applications/editors/sublime3/default.nix
@@ -66,6 +66,7 @@ in stdenv.mkDerivation {
   phases = [ "installPhase" ];
   installPhase = ''
     mkdir -p $out/bin
+    ln -s ${sublime}/sublime_text $out/bin/subl
     ln -s ${sublime}/sublime_text $out/bin/sublime
     ln -s ${sublime}/sublime_text $out/bin/sublime3
     mkdir -p $out/share/applications
