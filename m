From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser: add support for speech synthesis
Date: Sat, 19 Dec 2026 15:27:49 +0000
Message-ID: <604706.patch.70694e110dbc@nixpkgs.nixlore.dev>
In-Reply-To: <604706@nixpkgs.nixlore.dev>
References: <604706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604706/commits/70694e110dbc0b84e4f7f63f759b6a59e7aa0699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b15bfb835b1b618e6521a91119080acaf188bffa)
---
 pkgs/by-name/to/tor-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 84bdc2c060b6..6e39a09f86f5 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -55,6 +55,9 @@
   libvaSupport ? mediaSupport,
   libva,
 
+  speechSynthesisSupport ? stdenv.hostPlatform.isLinux,
+  speechd-minimal,
+
   # Whether to use IPC for communicating with Tor
   useIPCTorService ? false,
   # Whether to disable multiprocess support
@@ -100,6 +103,7 @@ let
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
+    ++ lib.optionals speechSynthesisSupport [ speechd-minimal ]
   );
 
   version = "16.0.4";
