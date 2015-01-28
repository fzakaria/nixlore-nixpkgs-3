From: "Michael Alyn Miller" <malyn@strangeGizmo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3: Make sure that man pages get installed
Date: Wed, 28 Jan 2015 04:36:07 +0000
Message-ID: <6013.patch.afb544230c41@nixpkgs.nixlore.dev>
In-Reply-To: <6013@nixpkgs.nixlore.dev>
References: <6013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6013/commits/afb544230c418e65816d549cb34f5af3e6fa54a4
X-GitHub-Login: malyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index 39705aca1162..19d72559c5fe 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram "$out/bin/i3-save-tree" --prefix PERL5LIB ":" "$PERL5LIB"
+    mkdir -p $out/man/man1
+    cp man/*.1 $out/man/man1
   '';
 
   meta = with stdenv.lib; {
