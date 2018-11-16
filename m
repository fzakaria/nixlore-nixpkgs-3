From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] elfutils: no need to worry about host/build bzip2 anymore, works
Date: Fri, 16 Nov 2018 14:18:09 +0000
Message-ID: <50456.patch.c6dd36ca65c4@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456/commits/c6dd36ca65c47026ed1f4cf6063fb1d1f15b8dab
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/elfutils/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index 1657b85aeaa8..98a0d329ecde 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -16,10 +16,7 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
-
-  # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
-  # as the host-bzip2 will be in the path.
-  nativeBuildInputs = [ m4 bison flex gettext bzip2 ];
+  nativeBuildInputs = [ m4 bison flex gettext ];
   buildInputs = [ zlib bzip2 xz ];
 
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
