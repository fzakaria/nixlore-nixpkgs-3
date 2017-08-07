From: "Alexander Gall" <alexander.gall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-utils: fix build recipe
Date: Mon, 07 Aug 2017 11:42:17 +0000
Message-ID: <28007.patch.494749e74b87@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007/commits/494749e74b87df81e003783d539c94deeefc9c78
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The substitutions of sed and awk are unnecessary.  The symlink for
gnused is actually broken.
---
 pkgs/tools/misc/cloud-utils/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/cloud-utils/default.nix b/pkgs/tools/misc/cloud-utils/default.nix
index af518e7efa98..4814c0735eb6 100644
--- a/pkgs/tools/misc/cloud-utils/default.nix
+++ b/pkgs/tools/misc/cloud-utils/default.nix
@@ -12,10 +12,7 @@ stdenv.mkDerivation {
   buildPhase = ''
     mkdir -p $out/bin
     cp bin/growpart $out/bin/growpart
-    sed -i 's|awk|gawk|' $out/bin/growpart
-    sed -i 's|sed|gnused|' $out/bin/growpart
-    ln -s sed $out/bin/gnused
-    wrapProgram $out/bin/growpart --prefix PATH : "${stdenv.lib.makeBinPath [ gnused gawk utillinux ]}:$out/bin"
+    wrapProgram $out/bin/growpart --prefix PATH : "${stdenv.lib.makeBinPath [ gnused gawk utillinux ]}"
   '';
   dontInstall = true;
   dontPatchShebangs = true;
