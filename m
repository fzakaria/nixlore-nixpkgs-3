From: "Matthew" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: propagate libuuid
Date: Wed, 10 Aug 2016 18:23:31 +0000
Message-ID: <17640.patch.02bbafdd8b92@nixpkgs.nixlore.dev>
In-Reply-To: <17640@nixpkgs.nixlore.dev>
References: <17640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17640/commits/02bbafdd8b92b723230e58fc8da96b4e2f943883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, this would fail because libuuid needed to be available.

> echo '#include <xfs/xfs.h>' | cc -E -
---
 pkgs/tools/filesystems/xfsprogs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
index 1ac11c9e5412..96e7931f14c8 100644
--- a/pkgs/tools/filesystems/xfsprogs/default.nix
+++ b/pkgs/tools/filesystems/xfsprogs/default.nix
@@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
     ./4.3.0-sharedlibs.patch
   ];
 
-  buildInputs = [ gettext libuuid readline ];
+  propagatedBuildInputs = [ libuuid ];
+  buildInputs = [ gettext readline ];
 
   outputs = [ "dev" "out" "bin" ]; # TODO: review xfs
 
