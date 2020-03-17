From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wine{Unstable,Staging}: 5.4 -> 5.5
Date: Tue, 17 Mar 2020 00:47:54 +0000
Message-ID: <82764.patch.ca008fe328eb@nixpkgs.nixlore.dev>
In-Reply-To: <82764@nixpkgs.nixlore.dev>
References: <82764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82764/commits/ca008fe328eb988fe2884ec5d625bda7acd81165
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 906bec3176df..0e3eb2ce6986 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -39,23 +39,19 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the SHA256 for staging as well.
-    version = "5.4";
+    version = "5.5";
     url = "https://dl.winehq.org/wine/source/5.x/wine-${version}.tar.xz";
-    sha256 = "0b052xrjb7099b7v5gx53vlzqxirik152q0fajcz25alz87jngjb";
+    sha256 = "1z7mvl6fgk7cg8vmy157r8azcz89srnckbzvsc6cva7a1fdi7qx0";
     inherit (stable) mono gecko32 gecko64;
   };
 
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "0pj49wzryaaj0zxz7zzza9b36yhhwmap485qsk145sd4q2jlfhcr";
+    sha256 = "0wcj73xcxsk5897m5fg14cjir2md167m09jjjv9z9n6157bfr9fw";
     owner = "wine-staging";
     repo = "wine-staging";
-    # FIXME: built from direct commit revision, due important post-release fix
-    # Revert to use `v${version}` after 5.5 release.
-    # Thanks to Zebediah Figura <z.figura12@gmail.com> for operative fixup.
-    ## rev = "v${version}";
-    rev = "a1246b5e921ea950851e4a971fb3dae535d7b982";
+    rev = "v${version}";
   };
 
   winetricks = fetchFromGitHub rec {
