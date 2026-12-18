From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimal-bootstrap.binutils-static: fix build for gcc 16 + glibc
Date: Fri, 18 Dec 2026 09:11:56 +0000
Message-ID: <604116.patch.f8c6d2703503@nixpkgs.nixlore.dev>
In-Reply-To: <604116@nixpkgs.nixlore.dev>
References: <604116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604116/commits/f8c6d270350373e4c5dc8ad0be5fb356d983d3f2
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When linked against glibc 2.44 on GCC 16, binutils can generate errors
relating to discarded const qualifiers.

Currently minimal-bootstrap doesn't build binutils in this
configuration, but it will be needed for a glibc-native binutils.
---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index a5d52d98bfb9..33961ee87547 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -67,7 +67,8 @@ let
     # unused in the bootstrap path and removed from the output
     "--disable-libctf"
     "--disable-plugins"
-  ];
+  ]
+  ++ lib.optional hostPlatform.isGnu "CFLAGS=\"-Wno-discarded-qualifiers -g -O2\"";
 in
 bash.runCommand "${pname}-${version}"
   {
