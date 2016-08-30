From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] libvirt: add patch to fix CVE-2016-5008
Date: Tue, 30 Aug 2016 03:03:17 +0000
Message-ID: <18105.patch.fdd3f94a976a@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/fdd3f94a976af9ff2fb6cfbf02131e06e1b274c2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 258a79bdb799..6a38ab30f7fa 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -16,7 +16,14 @@ stdenv.mkDerivation rec {
     sha256 = "1j2ar5gb6xcyw1mlpm0mfpiri6www9k5myaqjina87a3xd23r8lk";
   };
 
-  patches = [ ./build-on-bsd.patch ];
+  patches = [
+    ./build-on-bsd.patch
+    (fetchpatch {  # see http://security.libvirt.org/2016/0001.html
+      name = "libvirt-CVE-2016-5008";
+      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=46d27cde24b495320dc28bbf79134e0ce48c11b8";
+      sha256 = "19f6f8df57cr0sn6a1xf9ixa6vgjqmmzjf617pdj5gxy18aqn2pg";
+    })
+  ];
 
   nativeBuildInputs = [ makeWrapper pkgconfig ];
   buildInputs = [
