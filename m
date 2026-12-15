From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zram-generator: Remove systemd bound in pkgs
Date: Tue, 15 Dec 2026 12:04:40 +0000
Message-ID: <602744.patch.e06e6e9632a7@nixpkgs.nixlore.dev>
In-Reply-To: <602744@nixpkgs.nixlore.dev>
References: <602744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602744/commits/e06e6e9632a7353d7ec60b1c4b7d531b666aa3a4
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zram-generator/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 9952bcf85764..488d12e703d6 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace Makefile \
       --replace-fail 'target/$(BUILDTYPE)' 'target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$(BUILDTYPE)'
     substituteInPlace src/generator.rs \
-      --replace-fail 'Command::new("systemd-detect-virt")' 'Command::new("${systemd}/bin/systemd-detect-virt")' \
       --replace-fail 'Command::new("modprobe")' 'Command::new("${kmod}/bin/modprobe")'
     substituteInPlace src/config.rs \
       --replace-fail 'Command::new("/bin/sh")' 'Command::new("${bash}/bin/sh")'
