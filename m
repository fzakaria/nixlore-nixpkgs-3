From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] notify-client: 0.1.5 -> 0.1.6
Date: Sat, 26 Dec 2026 20:32:27 +0000
Message-ID: <607759.patch.f917096529e1@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/f917096529e10e7724be1da55c0b1d5f68690621
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/no/notify-client/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/notify-client/package.nix b/pkgs/by-name/no/notify-client/package.nix
index 02b035199a65..47817cd41bbb 100644
--- a/pkgs/by-name/no/notify-client/package.nix
+++ b/pkgs/by-name/no/notify-client/package.nix
@@ -20,20 +20,26 @@
 
 stdenv.mkDerivation rec {
   pname = "notify-client";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "ranfdev";
     repo = "notify";
     rev = "v${version}";
-    hash = "sha256-0p/XIGaawreGHbMRoHNmUEIxgwEgigtrubeJpndHsug=";
+    hash = "sha256-Tup5jI5quGnIvuw54HA2y4noGsa1zv01JiBFCtQOf4Y=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-hnv4XXsx/kmhH4YUTdTvvxxjbguHBx3TnUKacGwnCTw=";
+    hash = "sha256-fMzLKq3aixL3fQn4ogHmYk4rtC2A+2B8D/BPDfJToJw=";
   };
 
+  # Fix build with rust ≥1.100, fixed in ashpd 0.8.2
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/ashpd-*/src/desktop/clipboard.rs \
+      --replace-fail 'self.0.call("SetSelection"' 'self.0.call::<()>("SetSelection"'
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
