From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-bootstrap-tools-cross: remove broken i686-musl variant
Date: Mon, 25 Jun 2018 16:18:37 +0000
Message-ID: <42576.patch.f3693b06470b@nixpkgs.nixlore.dev>
In-Reply-To: <42576@nixpkgs.nixlore.dev>
References: <42576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42576/commits/f3693b06470bdd484a06bf8b25bffe059dcb7ae4
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not terribly difficult to get this working, but until it does
remove it so the cross jobset doesn't have the failures this introduces.
---
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index 6c217be4ea3c..0dd65bd2478d 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -14,7 +14,6 @@ in with (import ../../../lib).systems.examples; {
   armv7l     = make armv7l-hf-multiplatform;
   aarch64    = make aarch64-multiplatform;
   x86_64-musl  = make musl64;
-  i686-musl    = make musl32;
   armv6l-musl  = make muslpi;
   aarch64-musl = make aarch64-multiplatform-musl;
   riscv64 = make riscv64;
