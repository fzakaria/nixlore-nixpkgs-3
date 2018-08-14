From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-bin: fix for broken icons due to broken symlink
Date: Tue, 14 Aug 2018 10:29:49 +0000
Message-ID: <45019.patch.c508887ca342@nixpkgs.nixlore.dev>
In-Reply-To: <45019@nixpkgs.nixlore.dev>
References: <45019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45019/commits/c508887ca342db9073e17cfe0761db78fccaf389
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 12cf5c30df43..4d8e81834b85 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -162,6 +162,10 @@ stdenv.mkDerivation {
         fi
       done
 
+      if [ -e "$out/usr/lib/firefox-bin-${version}/" ]; then
+        ln -s $out/usr/lib/firefox-bin-${version} $out/usr/lib/firefox
+      fi
+
       find . -executable -type f -exec \
         patchelf --set-rpath "$libPath" \
           "$out/usr/lib/firefox-bin-${version}/{}" \;
