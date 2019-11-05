From: "Claudio Bley" <cbley@exa-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ntopng: Remove needless substitutions
Date: Tue, 05 Nov 2019 22:08:08 +0000
Message-ID: <72862.patch.400ac3dca362@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/400ac3dca362a85a2637c30f6b81ddd702dc4786
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substituteStream(): WARNING: pattern '/bin/rm' doesn't match anything in file 'autogen.sh'
...
substituteStream(): WARNING: pattern '/usr/local' doesn't match anything in file 'src/Ntop.cpp'
```
---
 pkgs/tools/networking/ntopng/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 41a4f4b0d674..24f013557d25 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -40,7 +40,6 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook groff pkgconfig which ];
 
   autoreconfPhase = ''
-    substituteInPlace autogen.sh --replace "/bin/rm" "rm"
     $shell autogen.sh
   '';
 
@@ -49,8 +48,6 @@ in stdenv.mkDerivation rec {
   '';
 
   preBuild = ''
-    substituteInPlace src/Ntop.cpp --replace "/usr/local" "$out"
-
     sed -e "s|\(#define CONST_DEFAULT_DATA_DIR\).*|\1 \"/var/lib/ntopng\"|g" \
         -e "s|\(#define CONST_DEFAULT_DOCS_DIR\).*|\1 \"$out/share/ntopng/httpdocs\"|g" \
         -e "s|\(#define CONST_DEFAULT_SCRIPTS_DIR\).*|\1 \"$out/share/ntopng/scripts\"|g" \
