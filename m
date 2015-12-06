From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualboxGuestAdditions: Add missing library paths to patchelf.
Date: Sun, 06 Dec 2015 18:41:20 +0000
Message-ID: <11509.patch.14e6d1be3d73@nixpkgs.nixlore.dev>
In-Reply-To: <11509@nixpkgs.nixlore.dev>
References: <11509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11509/commits/14e6d1be3d739bc031b91a297dd988bd7c1246a8
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/guest-additions/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index f4d8abb49abc..b6b05806a007 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
 
     for i in lib/VBoxOGL*.so
     do
-        patchelf --set-rpath $out/lib:${dbus}/lib $i
+        patchelf --set-rpath $out/lib:${dbus}/lib:${libXcomposite}/lib:${libXdamage}/lib:${libXext}/lib:${libXfixes}/lib $i
     done
 
     # FIXME: Virtualbox 4.3.22 moved VBoxClient-all (required by Guest Additions
