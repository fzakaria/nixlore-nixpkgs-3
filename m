From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wineUnstable: 5.3 -> 5.4
Date: Tue, 17 Mar 2020 00:47:53 +0000
Message-ID: <82764.patch.bcb29ee284a7@nixpkgs.nixlore.dev>
In-Reply-To: <82764@nixpkgs.nixlore.dev>
References: <82764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82764/commits/bcb29ee284a7f0ca1232009aa2493aee5f8a6cc8
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 62b1b7703ab5..906bec3176df 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -39,19 +39,23 @@ in rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the SHA256 for staging as well.
-    version = "5.3";
+    version = "5.4";
     url = "https://dl.winehq.org/wine/source/5.x/wine-${version}.tar.xz";
-    sha256 = "1pkzj3656ad0vmc7ciwfzn45lb2kxwbyymfwnqaa105dicicf6wv";
+    sha256 = "0b052xrjb7099b7v5gx53vlzqxirik152q0fajcz25alz87jngjb";
     inherit (stable) mono gecko32 gecko64;
   };
 
   staging = fetchFromGitHub rec {
     # https://github.com/wine-staging/wine-staging/releases
     inherit (unstable) version;
-    sha256 = "1mvhrvshyrj7lgjgka735z6j8idwd6j58bpg5nz1slgmlh1llrs6";
+    sha256 = "0pj49wzryaaj0zxz7zzza9b36yhhwmap485qsk145sd4q2jlfhcr";
     owner = "wine-staging";
     repo = "wine-staging";
-    rev = "v${version}";
+    # FIXME: built from direct commit revision, due important post-release fix
+    # Revert to use `v${version}` after 5.5 release.
+    # Thanks to Zebediah Figura <z.figura12@gmail.com> for operative fixup.
+    ## rev = "v${version}";
+    rev = "a1246b5e921ea950851e4a971fb3dae535d7b982";
   };
 
   winetricks = fetchFromGitHub rec {
