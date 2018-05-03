From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Thu, 03 May 2018 18:42:43 +0000
Message-ID: <39876.rc185900224@nixpkgs.nixlore.dev>
In-Reply-To: <39876.rc185793003@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev> <39876.rc185793003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#discussion_r185900224
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -13,30 +12,23 @@ buildGoPackage rec {
> [...]
>      tar --strip 1 -C $bin -xf $webApp
> +    ln -s $bin/bin/platform $bin/bin/mattermost-platform
>    '';
>  
> -  postInstall = ''
> -    ln -s $bin/bin/platform $bin/bin/mattermost-platform
> +  postFixup = ''
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $bin/bin/platform

I'm glad it works for you, but it doesn't for me:

```
$ ldd /nix/store/ph0pc99dkpsiz72lwcz173icylzvphkg-mattermost-4.9.1-bin/bin/mattermost-platform
        linux-vdso.so.1 =>  (0x00007fff81928000)
        libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007f6c5f3fd000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f6c5f033000)
        /lib64/ld-linux-x86-64.so.2 (0x00007f6c5f61a000)
```
I assume you are building it on NixOS? I'm building it on Ubuntu 16.04 with nix-build version 1.11.13.
