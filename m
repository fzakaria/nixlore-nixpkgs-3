From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: basic_cmds was installing binaries in the wrong path
Date: Tue, 08 Jan 2019 21:46:07 +0000
Message-ID: <53675.patch.7dafdc1400b9@nixpkgs.nixlore.dev>
In-Reply-To: <53675@nixpkgs.nixlore.dev>
References: <53675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53675/commits/7dafdc1400b9b0d8e1e76ae9a184097fe69d4283
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/basic_cmds/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
index f646e57549ea..4a0180dda7ae 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix
@@ -15,7 +15,7 @@ appleDerivation rec {
   installPhase = ''
     for f in Products/Release/*; do
       if [ -f $f ]; then
-        install -D $f $out/usr/bin/$(basename $f)
+        install -D $f $out/bin/$(basename $f)
       fi
     done
 
