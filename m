From: "Bodil Stokke" <bodil@bodil.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed superfluous $XDG_DATA_DIRS.
Date: Tue, 23 Sep 2014 21:02:32 +0000
Message-ID: <4241.patch.99e0bdde8aaf@nixpkgs.nixlore.dev>
In-Reply-To: <4241@nixpkgs.nixlore.dev>
References: <4241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4241/commits/99e0bdde8aaf7adc391725f2a91385149c541c7e
X-GitHub-Login: bodil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/notify-osd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/notify-osd/default.nix b/pkgs/applications/misc/notify-osd/default.nix
index 616b27336384..dfeae77d343b 100644
--- a/pkgs/applications/misc/notify-osd/default.nix
+++ b/pkgs/applications/misc/notify-osd/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     wrapProgram "$out/bin/notify-osd" \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:\$XDG_DATA_DIRS"
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
   '';
 
   meta = with stdenv.lib; {
