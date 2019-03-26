From: "Aaron Lindsay" <aerialx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fixup! msp430: vendor header package
Date: Tue, 26 Mar 2019 04:53:36 +0000
Message-ID: <58330.patch.a4cc81746a0d@nixpkgs.nixlore.dev>
In-Reply-To: <58330@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330/commits/a4cc81746a0de17ffceeb90a3700fe242cb5cb5b
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/msp430/gcc-support.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/msp430/gcc-support.nix b/pkgs/development/misc/msp430/gcc-support.nix
index 297ae41bfe86..a6f84bc86d7d 100644
--- a/pkgs/development/misc/msp430/gcc-support.nix
+++ b/pkgs/development/misc/msp430/gcc-support.nix
@@ -11,8 +11,9 @@ in stdenvNoCC.mkDerivation {
   };
 
   buildCommand = ''
-    install -Dm0644 -t $out/lib $src/include/*.ld
-    install -Dm0644 -t $out/include $src/include/*.h $src/include/devices.csv
+    find $src/include -name '*.ld' | xargs install -Dm0644 -t $out/lib
+    find $src/include -name '*.h' | xargs install -Dm0644 -t $out/include
+    install -Dm0644 -t $out/include $src/include/devices.csv
 
     # appease bintoolsWrapper_addLDVars, search path needed for ld scripts
     touch $out/lib/lib
