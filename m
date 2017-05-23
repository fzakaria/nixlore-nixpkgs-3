From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add comment to explain why a line is in comments instead of it having been removed
Date: Tue, 23 May 2017 13:12:04 +0000
Message-ID: <26019.patch.f3f5ec770959@nixpkgs.nixlore.dev>
In-Reply-To: <26019@nixpkgs.nixlore.dev>
References: <26019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26019/commits/f3f5ec770959ca4eabc6a8a63a850f886cb637f3
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/bluez5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/bluez/bluez5.nix b/pkgs/os-specific/linux/bluez/bluez5.nix
index 9f4d5e8cea22..c637fc2b3d31 100644
--- a/pkgs/os-specific/linux/bluez/bluez5.nix
+++ b/pkgs/os-specific/linux/bluez/bluez5.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
   # FIXME: Move these into a separate package to prevent Bluez from
   # depending on Python etc.
   postInstall = ''
+    # gatttool is no longer built by default. The following line is just
+    # for historical reference and should be removed if no longer
+    # deemed necessary
     #cp ./attrib/gatttool $out/bin/gatttool
     mkdir -p $test/test
     cp -a test $test
