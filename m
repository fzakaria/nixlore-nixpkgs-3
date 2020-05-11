From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Mon, 11 May 2020 22:00:09 +0000
Message-ID: <86291.c626988395@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-626988395
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clefru I can confirm that this diff:

```diff
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 9ff2f06d..62a9e533 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
       "--sysconfdir=/etc"
       "--localstatedir=/var"
       "--enable-docs"
+      "--enable-tools"
+      "--enable-guest-agent"
     ]
     # disable sysctl check on darwin.
     ++ optional stdenv.isDarwin "--cpu=x86_64"
```

fixes the issue with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` 👍 

There is this weird (non-fatal) "no such file or directory":
```
patching script interpreter paths in /nix/store/b2k55yi7gz9ymq7bfgwx8zl64pww9zpz-qemu-5.0.0
checking for references to /build/ in /nix/store/b2k55yi7gz9ymq7bfgwx8zl64pww9zpz-qemu-5.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
find: '/nix/store/zlqhgxwz0klwh7xpb6waqy0p3xdwiqyn-qemu-5.0.0-ga': No such file or directory
strip is /nix/store/1zf4cnaaidjajwb4gx4mnkqc5dypkcdy-binutils-2.31.1/bin/strip
building '/nix/store/nkn0nlk68p8a0nyf9kzafv0cn2zch3ik-dbus-1.drv'..
```

but it was there even with `qemu-4.2.0` so I'd say it's ok.

NOTE: `--enable-tools` is required as it was made non-default a while ago, and `guest-agent` is automatically disabled if tools are disabled and QEMU is compiling user-only
