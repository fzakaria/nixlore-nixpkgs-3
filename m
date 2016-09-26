From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj470dw: split into mfcj470dwlpr and mfcj470dwcupswrapper
Date: Mon, 26 Sep 2016 15:49:36 +0000
Message-ID: <18700.rc80507106@nixpkgs.nixlore.dev>
In-Reply-To: <18700.rc79903567@nixpkgs.nixlore.dev>
References: <18700@nixpkgs.nixlore.dev> <18700.rc79903567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18700#discussion_r80507106
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    patchelf --set-interpreter ${stdenv.glibc.out}/lib/ld-linux.so.2 $out/opt/brother/Printers/mfcj470dw/lpd/brmfcj470dwfilter
> +
> +    mkdir -p $out/lib/cups/filter/
> +    ln -s $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw $out/lib/cups/filter/brother_lpdwrapper_mfcj470dw
> +
> +    wrapProgram $out/opt/brother/Printers/mfcj470dw/lpd/psconvertij2 \
> +    --prefix PATH ":" "${gawk}/bin" \

Thank you, I didn't know that. Updated the commit.
