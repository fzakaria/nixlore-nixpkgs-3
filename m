From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Create firmware output path without links.
Date: Sun, 24 Aug 2014 15:58:15 +0000
Message-ID: <3764.patch.a3a0e447e7b4@nixpkgs.nixlore.dev>
In-Reply-To: <3764@nixpkgs.nixlore.dev>
References: <3764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3764/commits/a3a0e447e7b468cd942df3ab3295199364694767
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Especially when "${kernel}/lib/firmware" is referenced, the store path
for firmware could get quite large (>= 150 MB on x86_64-linux), and for
example in VM tests this closure will end up being included in the
initrd.

Instead of building up a link farm, we now just dereference/copy over
all files into the firmware closure.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/hardware/udev.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 068d14217a2c..2561821451c4 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -182,11 +182,12 @@ in
         Note that you can also add firmware packages to this
         list as these are directories in the nix store.
       '';
-      apply = list: pkgs.buildEnv {
+      apply = list: stdenv.mkDerivation {
         name = "firmware";
-        paths = list;
-        pathsToLink = [ "/" ];
-        ignoreCollisions = true;
+        buildCommand = flip concatMapStrings list (path: ''
+          cd "${path}"
+          find . ! -type d | xargs -i install -D -m 0444 {} "$out/{}"
+        '');
       };
     };
 
