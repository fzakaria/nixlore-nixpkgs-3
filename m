From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] pulseaudio: disable OSS wrapper on 32-bit, actually make that option work
Date: Thu, 31 Dec 2026 11:25:54 +0000
Message-ID: <609787.patch.8276a6931e77@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/8276a6931e7746187ca164084cca3779c100e7d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112554.VJ04YaQkzT_PUwvu6kC4Sf-UToEcuuLRgSE_7bVwQek@z>

---
 pkgs/by-name/pu/pulseaudio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 4832b6bbd8de..f67c68e78859 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -51,7 +51,8 @@
   jackaudioSupport ? false,
 
   # Whether to build the OSS wrapper ("padsp").
-  ossWrapper ? true,
+  # Disabled on 32-bit due to https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/work_items/3770
+  ossWrapper ? !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.is32bit,
 
   airtunesSupport ? false,
 
@@ -231,6 +232,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "consolekit" false)
     (lib.mesonEnable "dbus" false)
     (lib.mesonEnable "glib" false)
+  ]
+  ++ lib.optionals (!ossWrapper) [
     (lib.mesonEnable "oss-output" false)
   ];
 
