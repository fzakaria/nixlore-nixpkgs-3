From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl-sdr: Move udev rules
Date: Mon, 11 Feb 2019 19:48:43 +0000
Message-ID: <55576.patch.6860ed0ee468@nixpkgs.nixlore.dev>
In-Reply-To: <55576@nixpkgs.nixlore.dev>
References: <55576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55576/commits/6860ed0ee4686a5619e8328f9923b7f2ee363fb5
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index aedc847ee69f..cdeb6cb44efc 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -19,8 +19,7 @@ stdenv.mkDerivation rec {
   #   rules manually.
   # * Propagate libusb-1.0 dependency in pkg-config file.
   postInstall = stdenv.lib.optionalString stdenv.isLinux ''
-    mkdir -p "$out/etc/udev/rules.d/"
-    cp ../rtl-sdr.rules "$out/etc/udev/rules.d/99-rtl-sdr.rules"
+    install -Dm=644 ../rtl-sdr.rules $out/lib/udev/rules.d/99-rtl-sdr.rules
 
     pcfile="$out"/lib/pkgconfig/librtlsdr.pc
     grep -q "Requires:" "$pcfile" && { echo "Upstream has added 'Requires:' in $(basename "$pcfile"); update nix expression."; exit 1; }
