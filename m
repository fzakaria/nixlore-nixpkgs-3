From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pulseaudio: disable OSS wrapper on 32-bit, actually make that option work
Date: Sun, 25 Oct 2026 06:38:04 +0000
Message-ID: <578642.patch.e5b88f428df8@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/e5b88f428df8e3ebecb2871fca34109c669f246e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025063804.H6Dq4XNOSFh1ojtqAlQxY4UYtZcUaX8R8PFerDeED3s@z>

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
 
