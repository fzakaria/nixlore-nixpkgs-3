From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/systems: Add uClibc just like MUSL
Date: Thu, 10 May 2018 04:29:13 +0000
Message-ID: <40269.patch.e42a7a5c0bde@nixpkgs.nixlore.dev>
In-Reply-To: <40269@nixpkgs.nixlore.dev>
References: <40269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40269/commits/e42a7a5c0bdeb4c40921d319ae6a14f7e304e4df
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 1 +
 lib/systems/inspect.nix | 1 +
 lib/systems/parse.nix   | 3 +++
 3 files changed, 5 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index bd408e00bb14..9b9308246098 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -29,6 +29,7 @@ rec {
         /**/ if final.isDarwin              then "libSystem"
         else if final.isMinGW               then "msvcrt"
         else if final.isMusl                then "musl"
+        else if final.isUClibc              then "uclibc"
         else if final.isAndroid             then "bionic"
         else if final.isLinux /* default */ then "glibc"
         # TODO(@Ericson2314) think more about other operating systems
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 91ae2cd2557e..6738ae3d441e 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -36,6 +36,7 @@ rec {
 
     isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf ];
+    isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
     isKexecable    = map (family: { kernel = kernels.linux; cpu.family = family; })
                        [ "x86" "arm" "aarch64" "mips" ];
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index ffedd98c98d8..7ba06f129db8 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -193,6 +193,9 @@ rec {
     musleabi = {};
     musleabihf = {};
     musl = {};
+    uclibceabihf = {};
+    uclibceabi = {};
+    uclibc = {};
 
     unknown = {};
   };
