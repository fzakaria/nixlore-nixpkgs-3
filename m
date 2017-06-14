From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Wed, 14 Jun 2017 00:27:13 +0000
Message-ID: <26007.c308285395@nixpkgs.nixlore.dev>
In-Reply-To: <26007@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#issuecomment-308285395
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by applying this diff:
```patch
diff --git a/pkgs/stdenv/linux/bootstrap-files/aarch64.nix b/pkgs/stdenv/linux/bootstrap-files/aarch64.nix
index ca7e84502a..99d45d7f81 100644
--- a/pkgs/stdenv/linux/bootstrap-files/aarch64.nix
+++ b/pkgs/stdenv/linux/bootstrap-files/aarch64.nix
@@ -4,8 +4,6 @@
     sha256 = "12qcml1l67skpjhfjwy7gr10nc86gqcwjmz9ggp7knss8gq8pv7f";
     executable = true;
   };
-  bootstrapTools = import <nix/fetchurl.nix> {
-    url = http://nixos-arm.dezgeg.me/bootstrap-aarch64-2017-03-11-bb3ef8/bootstrap-tools.tar.xz;
-    sha256 = "1075d5n4yclbhgisi6ba50601mw3fhivlkjs462qlnq8hh0xc7nq";
-  };
+  bootstrapTools = /nix/store/lwg73g7mxsbpv1nr2xhaam61b42rl596-stdenv-bootstrap-tools-cross-aarch64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz;
+  # bootstrapTools = "/nix/store/lwg73g7mxsbpv1nr2xhaam61b42rl596-stdenv-bootstrap-tools-cross-aarch64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz";
 }
```
and running `nix-build . -A hello` on an aarch64 box worked great:
```
$ file result/bin/hello 
result/bin/hello: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/9br8761qwvvg7m301g47xz7yn9vm0ci7-glibc-2.25/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, not stripped

$ ./result/bin/hello 
Hello, world!
```
