From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vym: install man page
Date: Sat, 16 Nov 2019 05:19:56 +0000
Message-ID: <73483.patch.ea0cb67505c5@nixpkgs.nixlore.dev>
In-Reply-To: <73483@nixpkgs.nixlore.dev>
References: <73483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73483/commits/ea0cb67505c5e21b09a58d2ef63e05136a3ad32e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vym/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
index de97a76d2154..c8a23fbf776d 100644
--- a/pkgs/applications/misc/vym/default.nix
+++ b/pkgs/applications/misc/vym/default.nix
@@ -14,6 +14,12 @@ mkDerivation rec {
   nativeBuildInputs = [ pkgconfig qmake ];
   buildInputs = [ qtscript qtsvg ];
 
+  postInstall = ''
+    install -Dm755 -t $out/share/man/man1 doc/*.1.gz
+  '';
+
+  dontGzipMan = true;
+
   meta = with stdenv.lib; {
     description = "A mind-mapping software";
     longDescription = ''
