From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio3: add version 3
Date: Fri, 12 Jul 2019 08:59:00 +0000
Message-ID: <64653.patch.1dad599828c9@nixpkgs.nixlore.dev>
In-Reply-To: <64653@nixpkgs.nixlore.dev>
References: <64653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64653/commits/1dad599828c9375c03d36da9d3994cd1a9d24ef8
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio3.nix       | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  |  5 ++++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
new file mode 100644
index 000000000000..c9a8b8dfb68e
--- /dev/null
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -0,0 +1,16 @@
+{ fetchurl, bitwig-studio1,
+  pulseaudio }:
+
+bitwig-studio1.overrideAttrs (oldAttrs: rec {
+  name = "bitwig-studio-${version}";
+  version = "3.0";
+
+  src = fetchurl {
+    url    = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
+    sha256 = "0p7wi1srfzalb0rl94vqppfbnxdfwqzgg5blkdwkf4sx977aihpv";
+  };
+
+  runtimeDependencies = [
+    pulseaudio
+  ];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b56dbe6c156..6f752268e315 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17121,7 +17121,10 @@ in
   bitwig-studio2 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio2.nix {
     inherit (pkgs) bitwig-studio1;
   };
-  bitwig-studio = bitwig-studio2;
+  bitwig-studio3 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio3.nix {
+    inherit (pkgs) bitwig-studio1;
+  };
+  bitwig-studio = bitwig-studio3;
 
   bgpdump = callPackage ../tools/networking/bgpdump { };
 
