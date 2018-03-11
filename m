From: "Nicolas Schneider" <nioncode+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacefm: fix segfault by exporting shared-mime-info/share in XDG_DATA_DIRS
Date: Sun, 11 Mar 2018 12:27:15 +0000
Message-ID: <36797.patch.a807035927a0@nixpkgs.nixlore.dev>
In-Reply-To: <36797@nixpkgs.nixlore.dev>
References: <36797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36797/commits/a807035927a07c56d084689addb59b2a4b0a853f
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/spacefm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
index 1e4e72c4e484..d601455931cb 100644
--- a/pkgs/applications/misc/spacefm/default.nix
+++ b/pkgs/applications/misc/spacefm/default.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
+  '';
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
     gtk3 udev desktop-file-utils shared-mime-info intltool
