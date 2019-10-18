From: "Ryan Fitzsimon" <ryanfitzsimon@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rrsync: Make perl a run-time dependency
Date: Fri, 18 Oct 2019 13:20:19 +0000
Message-ID: <71344.patch.6142b68741c5@nixpkgs.nixlore.dev>
In-Reply-To: <71344@nixpkgs.nixlore.dev>
References: <71344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71344/commits/6142b68741c5b78f214e1617a78236dfcbe7e614
X-GitHub-Login: ryanfitzsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl is a run-time dependency, so it should be in buildInputs rather
than nativeBuildInputs.

This has been preventing patchShebangsAuto() in fixupOutputHooks from
patching the /usr/bin/perl interpreter shebang in $out/bin/rrsync since
61bc03c017f18e2fe54d209ae8ba8a42033b9564.

Resolves #71198
---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index 19e2eaa5fa23..19be478b0f1e 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -8,8 +8,7 @@ stdenv.mkDerivation {
 
   src = base.src;
 
-  buildInputs = [ rsync ];
-  nativeBuildInputs = [perl];
+  buildInputs = [ rsync perl ];
 
   # Skip configure and build phases.
   # We just want something from the support directory
