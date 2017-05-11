From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] glusterfs: Enable parallel building.
Date: Thu, 11 May 2017 16:39:46 +0000
Message-ID: <25709.patch.01bbdae2fea6@nixpkgs.nixlore.dev>
In-Reply-To: <25709@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709/commits/01bbdae2fea6b68c05ff1c5b14a0243854861600
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked for determinism with `nix-build --option build-repeat 10`.
---
 pkgs/tools/filesystems/glusterfs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
index de36606678ae..ef813a627d5b 100644
--- a/pkgs/tools/filesystems/glusterfs/default.nix
+++ b/pkgs/tools/filesystems/glusterfs/default.nix
@@ -91,6 +91,8 @@ rec {
 
   makeFlags = "DESTDIR=$(out)";
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     cp -r $out/$out/* $out
     rm -r $out/nix
