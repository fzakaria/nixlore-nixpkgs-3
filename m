From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aptly: simplify wrapping by using makeBinPath
Date: Mon, 21 Nov 2016 22:59:25 +0000
Message-ID: <20622.patch.f573c8576e20@nixpkgs.nixlore.dev>
In-Reply-To: <20622@nixpkgs.nixlore.dev>
References: <20622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20622/commits/f573c8576e20d3c4af706dce1f143b6c3742480e
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/aptly/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
index b61bd1a80c6a..149b9aebffc9 100644
--- a/pkgs/tools/misc/aptly/default.nix
+++ b/pkgs/tools/misc/aptly/default.nix
@@ -20,10 +20,7 @@ buildGoPackage rec {
   postInstall = ''
     rm $bin/bin/man
     wrapProgram "$bin/bin/aptly" \
-      --prefix PATH ":" "${gnupg1compat}/bin" \
-      --prefix PATH ":" "${bzip2.bin}/bin" \
-      --prefix PATH ":" "${xz.bin}/bin" \
-      --prefix PATH ":" "${graphviz}/bin"
+      --prefix PATH ":" "${stdenv.lib.makeBinPath [ gnupg1compat bzip2 xz graphviz ]}"
   '';
 
   meta = with stdenv.lib; {
