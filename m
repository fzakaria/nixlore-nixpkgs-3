From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] lilypond: set some HOME during the build for Metafont
Date: Sun, 10 Apr 2016 18:45:54 +0000
Message-ID: <14575.patch.6dd99f177c85@nixpkgs.nixlore.dev>
In-Reply-To: <14575@nixpkgs.nixlore.dev>
References: <14575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14575/commits/6dd99f177c852bb28834245144915076ae926ebd
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a97cfb91f9f76f463bc0b9bc1a08850e737201a)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/misc/lilypond/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 8b2be0914e3e..731dc263a022 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec{
     # confused the version detection…
     sed -re 's%("[$]exe" --version .*)([|\\] *$)%\1 | sed -re "s@/nix/store/[a-z0-9]{32}-@@" \2%' \
       -i configure
+
+    export HOME=$TMPDIR/home
   '';
 
   postInstall = ''
