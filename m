From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libqb: limit fixup to linux
Date: Mon, 04 Mar 2019 04:30:12 +0000
Message-ID: <56804.patch.287d4b7d4d9e@nixpkgs.nixlore.dev>
In-Reply-To: <56804@nixpkgs.nixlore.dev>
References: <56804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56804/commits/287d4b7d4d9e44e3a263969ee8ca5bd18a267533
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully fixes the build on Darwin.
---
 pkgs/development/libraries/libqb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libqb/default.nix b/pkgs/development/libraries/libqb/default.nix
index 4efda5c67abb..a1f87fbe132b 100644
--- a/pkgs/development/libraries/libqb/default.nix
+++ b/pkgs/development/libraries/libqb/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec{
   ];
 
   # Purity fix
-  preFixup = ''
+  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
     grep -q "$TMPDIR" "$out"/lib/libqb.la
     sed -i "s,\(inherited_linker_flags='\).*,\1'," "$out"/lib/libqb.la
   '';
