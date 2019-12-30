From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix perl-substitution in rrsync
Date: Mon, 30 Dec 2019 21:54:30 +0000
Message-ID: <76721.patch.05ea7edc80da@nixpkgs.nixlore.dev>
In-Reply-To: <76721@nixpkgs.nixlore.dev>
References: <76721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76721/commits/05ea7edc80da739e745c8a8b7ed8854a8e9b4a15
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no (more) perl in /usr/bin
---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index 19be478b0f1e..863915fa0de8 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
+    substituteInPlace support/rrsync --replace /usr/bin/perl ${perl}/bin/perl
   '';
 
   installPhase = ''
