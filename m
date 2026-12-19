From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] alvr: ffmpeg_6 fix build failure by disabling svt-av1
Date: Sat, 19 Dec 2026 09:39:14 +0000
Message-ID: <604580.patch.68fb9b5fb09f@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/68fb9b5fb09fd870812e9265d9574d8934c62056
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously ffmpeg_6 included patches to work with svt-av1, but since
bumping in #599486, these are no longer needed.
Because alvr ffmpeg pins ffmpeg to version 6.0.0, this breaks the
build. However upstream ALVR ffmpeg doesn't use svt-av1, so we can
just disable it (https://github.com/alvr-org/ALVR/blob/a9f6542fa507a841f40ab4f3fcb531427cd02550/alvr/xtask/src/dependencies.rs#L153-L178)
---
 pkgs/by-name/al/alvr/ffmpeg.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alvr/ffmpeg.nix b/pkgs/by-name/al/alvr/ffmpeg.nix
index 356b1800bd6d..2a093edaada2 100644
--- a/pkgs/by-name/al/alvr/ffmpeg.nix
+++ b/pkgs/by-name/al/alvr/ffmpeg.nix
@@ -9,6 +9,7 @@
   hash = "sha256-RVbgsafIbeUUNXmUbDQ03ZN42oaUo0njqROo7KOQgv0=";
 
   withHardcodedTables = false;
+  withSvtav1 = false;
 
   withHtmlDoc = false;
   withManPages = false;
