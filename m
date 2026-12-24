From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xorgproto: backport applewmproto 1.5.0
Date: Thu, 24 Dec 2026 18:14:18 +0000
Message-ID: <606988.patch.16be200d69a8@nixpkgs.nixlore.dev>
In-Reply-To: <606988@nixpkgs.nixlore.dev>
References: <606988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606988/commits/16be200d69a839a10fc02f666fe82a70a7f98860
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224181418.4qjYBGyVMRSnSYbGI0LYUsdip4cZbglyjz6USsgNJ3w@z>

XQuartz 26.1 uses AppleWM requests added after xorgproto 2026.1.
---
 pkgs/by-name/xo/xorgproto/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/xo/xorgproto/package.nix b/pkgs/by-name/xo/xorgproto/package.nix
index eb1c2da89412..8c29bd973c6a 100644
--- a/pkgs/by-name/xo/xorgproto/package.nix
+++ b/pkgs/by-name/xo/xorgproto/package.nix
@@ -22,6 +22,32 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # small fix for mingw
     ./meson.patch
+
+    # XQuartz 26.1 requires applewmproto 1.5.0, added after xorgproto 2026.1.
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/8612407f4c378256444bcf1b6cd944c6126156b9.patch";
+      hash = "sha256-MMuyw1I2YtZoCYBOVpassLifjXyZKcfjGt6GGDFitD0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/b70b03835702df6d634fd69d78346d27526f1dc1.patch";
+      hash = "sha256-R353w/4mLlbXqawLXrp7uKIqT5aYRQrOTLl0L/Mg6O0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/ebf3a4ec0d085ca868355452ee8ec67b8d3fd2bf.patch";
+      hash = "sha256-NVcjMXVMmQpJASY9fF95EIvZojTehNUxCQQVifnwVpM=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/5a466b7a5570562552cd84c4368a09504a59e53c.patch";
+      hash = "sha256-GWu6Df2niXaP4fD0lEOEzaYExJ3L6WQW06tLCCOjaoA=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/8cb1012599ccbd4eeb9586a32ed187895cad6a18.patch";
+      hash = "sha256-6zg7Zpfb3UrADH7FFKii5wfodQpgLNOZgs+a3e5wLNk=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/proto/xorgproto/-/commit/cf372ed67f95eefd607c5648cbee8bd3f053246c.patch";
+      hash = "sha256-9IZnGVbRu4AzL89kjnWMBQo06ONN62HA/AKGzQAzLDE=";
+    })
   ];
 
   strictDeps = true;
