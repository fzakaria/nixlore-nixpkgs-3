From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Mon, 08 Apr 2019 10:36:18 +0000
Message-ID: <59105.rc272982375@nixpkgs.nixlore.dev>
In-Reply-To: <59105.rc272981784@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev> <59105.rc272981784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#discussion_r272982375
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -57,4 +57,62 @@ rec {
> [...]
> +
> +      unpackPhase = "true";
> +      installPhase = ''
> +        unxz -c $src > $out
> +      '';
> +    };
> +  in rec {
> +    patch = unpackedPatch;

```
[...]
Hunk #1 succeeded at 155 (offset 24 lines).
patching file sound/usb/line6/pcm.c
patching file tools/objtool/Makefile
Hunk #1 FAILED at 31.
1 out of 1 hunk FAILED -- saving rejects to file tools/objtool/Makefile.rej
builder for '/nix/store/qb8k5whqxapcb3yknyqssfrfqpljif9p-linux-config-4.19.34.drv' failed with exit code 1                                                                                                       
cannot build derivation '/nix/store/lsdl2wy98a73d1s7rvl4qknnjp2s2ha6-linux-4.19.34.drv': 1 dependencies couldn't be built 
```
