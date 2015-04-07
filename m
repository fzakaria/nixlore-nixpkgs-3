From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: bumps to 4.0.6
Date: Tue, 07 Apr 2015 13:38:48 +0000
Message-ID: <7238.patch.64758a6429c7@nixpkgs.nixlore.dev>
In-Reply-To: <7238@nixpkgs.nixlore.dev>
References: <7238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7238/commits/64758a6429c77f9b8a2bcd47d0666a12763fba7c
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/torbrowser.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/torbrowser.nix b/pkgs/tools/security/tor/torbrowser.nix
index 3e6e50281118..b91dc65219bf 100644
--- a/pkgs/tools/security/tor/torbrowser.nix
+++ b/pkgs/tools/security/tor/torbrowser.nix
@@ -20,13 +20,13 @@ let
 
 in stdenv.mkDerivation rec {
   name = "tor-browser-${version}";
-  version = "4.0.5";
+  version = "4.0.6";
 
   src = fetchurl {
     url = "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux${bits}-${version}_en-US.tar.xz";
     sha256 = if bits == "64" then
-      "0w1vq2fvk0ik503vz02znk80ywpnsybx0sc6906q7sbk3i7ggxp1" else
-      "1yljz43kyl6pmri1xnxmfxh6nphczvwgbrdgdsimc05zsfbrh363";
+      "d954510bf812f624945bdba8e1c37e23573de89e2f159d7c89a3e3589a765559" else
+      "89ce71312f5d73fc2af637a93d7697587b2132fce0e9f6e815b25ddba66518d0";
   };
 
   patchPhase = ''
