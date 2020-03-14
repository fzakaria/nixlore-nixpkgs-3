From: "ydlr" <ydlr@ydlr.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-generate-from-cpan: remove unkown license
Date: Sat, 14 Mar 2020 05:43:48 +0000
Message-ID: <82541.patch.5e2beafd022f@nixpkgs.nixlore.dev>
In-Reply-To: <82541@nixpkgs.nixlore.dev>
References: <82541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82541/commits/5e2beafd022f886107ac3be5911c5bda4dc9676f
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leave license empty when it is not provided. This prevents packages from
failing to build because the license is set to
`stdenv.lib.licenses.unkown`.

There will still be a warning about the unkown license.
---
 maintainers/scripts/nix-generate-from-cpan.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/nix-generate-from-cpan.pl b/maintainers/scripts/nix-generate-from-cpan.pl
index e04d3713e9a1..d258f4df8d8e 100755
--- a/maintainers/scripts/nix-generate-from-cpan.pl
+++ b/maintainers/scripts/nix-generate-from-cpan.pl
@@ -164,7 +164,7 @@ Readonly::Hash my %LICENSE_MAP => (
 
     # License not provided in metadata.
     unknown => {
-        licenses => [qw( unknown )],
+        licenses => [],
         amb      => 1
     }
 );
