From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Thu, 03 May 2018 13:16:39 +0000
Message-ID: <39876.rc185793003@nixpkgs.nixlore.dev>
In-Reply-To: <39876.patch.1da20cfb5974@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev> <39876.patch.1da20cfb5974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#discussion_r185793003
X-GitHub-Login: Mic92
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

Why is this necessary? 

```console
$ /nix/store/6b0jynb0szqj81cxsl8y1ivhswxw3wn9-mattermost-4.9.1-bin/bin/mattermost-platform  --help
```

works for me

```
$ ldd /nix/store/6b0jynb0szqj81cxsl8y1ivhswxw3wn9-mattermost-4.9.1-bin/bin/mattermost-platform
        linux-vdso.so.1 (0x00007f866dfe6000)
        libpthread.so.0 => /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libpthread.so.0 (0x00007f866dba5000)
        libc.so.6 => /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/libc.so.6 (0x00007f866d7f1000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f866ddc4000)
```
