From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnugrep: fix cross-compilation (buildInputs -> nativeBuildInputs)
Date: Sat, 20 Jun 2015 10:32:14 +0000
Message-ID: <8433.patch.cb95512943c7@nixpkgs.nixlore.dev>
In-Reply-To: <8433@nixpkgs.nixlore.dev>
References: <8433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8433/commits/cb95512943c7e4eb1c5de4236fe270054d1494a1
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can finally build bootstrap-tools-cross:

  $ nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
  /nix/store/59zrljz7hrjfliychv62r386y3yrfrah-build
  /nix/store/4701h00w1rynd0n8s1ax490ygl8v75z5-busybox-1.23.2-armv7l-unknown-linux-gnueabi
  /nix/store/37bsa3sk07lp714gryny9z8q0pj6bfha-coreutils-8.23-armv7l-unknown-linux-gnueabi
  /nix/store/wy9xvcfd6mwlzskpc0wf0zv6wm88haaz-curl-7.42.1-armv7l-unk

Instead of this (current) build error:

  $ nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A armv7l
  ...
  checking whether we are cross compiling... yes
  checking for suffix of object files... o
  checking whether we are using the GNU C compiler... no
  configure: error: in `/tmp/nix-build-gnugrep-2.21-armv7l-unknown-linux-gnueabi.drv-4/grep-2.21':
  configure: error: C compiler cannot create executables
  See `config.log' for more details

config.log shows that it failed due to host glibc being used instead of target
glibc.
---
 pkgs/tools/text/gnugrep/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index d03db13ed420..12b2b69853f8 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   patches = [ ./cve-2015-1345.patch ];
 
-  buildInputs = [ pcre libiconv ];
+  nativeBuildInputs = [ pcre libiconv ];
 
   # cygwin: FAIL: multibyte-white-space
   doCheck = !stdenv.isDarwin && !stdenv.isCygwin;
