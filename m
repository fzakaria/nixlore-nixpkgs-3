From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnvme: drop unused systemd dependency
Date: Tue, 29 Dec 2026 18:24:34 +0000
Message-ID: <609048.patch.df26c37a5500@nixpkgs.nixlore.dev>
In-Reply-To: <609048@nixpkgs.nixlore.dev>
References: <609048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609048/commits/df26c37a5500c6cabbfe8b33763112a1e4a1af28
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream dropped its usage of systemd in october 2021. references:

- issue: https://redirect.github.com/linux-nvme/libnvme/issues/62
- pr: https://redirect.github.com/linux-nvme/libnvme/pull/63
- commit: https://github.com/linux-nvme/libnvme/commit/d24048bb02ec29bd2e148d56fef6d345e7ffa7a1

diffoscope reports no meaningful change in the output, other than
changes to self-referencing paths.
---
 pkgs/by-name/li/libnvme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libnvme/package.nix b/pkgs/by-name/li/libnvme/package.nix
index 1eace8c42bc7..58c2925194c7 100644
--- a/pkgs/by-name/li/libnvme/package.nix
+++ b/pkgs/by-name/li/libnvme/package.nix
@@ -12,7 +12,6 @@
   python3,
   stdenv,
   swig,
-  systemd,
   # ImportError: cannot import name 'mlog' from 'mesonbuild'
   withDocs ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
@@ -49,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     keyutils
     json_c
     openssl
-    systemd
     python3
   ];
 
