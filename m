From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Tue, 09 May 2017 19:26:32 +0000
Message-ID: <25654.rc115580301@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115580301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix b/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --replace "PRINTER =~" "PRINTER = \"MFCL2700DN\"; #"
> +
> +    wrapProgram $dir/lpd/filter_MFCL2700DN \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [
> +        coreutils ghostscript gnugrep gnused which
> +      ]}
> +
> +    interpreter=${stdenv.cc.libc.out}/lib/ld-linux.so.2

```
interpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
```

is a little bit more portable.
