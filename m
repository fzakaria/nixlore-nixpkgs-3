From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] linux/stdenv: Bootstrap can provide the ca-bundle as the new boostrap-tools has it
Date: Sun, 31 May 2015 02:38:59 +0000
Message-ID: <8082.patch.c5bdb504f800@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082/commits/c5bdb504f80032858b9c66fc87571f538cbf7ef7
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e8f7c2ac25e1..804e2695e303 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -80,6 +80,7 @@ rec {
         fetchurlBoot = import ../../build-support/fetchurl {
           stdenv = stage0.stdenv;
           curl = bootstrapTools;
+          ca_cert_file = "${bootstrapTools}/etc/ssl/certs/ca-bundle.crt";
         };
 
         cc = if isNull gccPlain
