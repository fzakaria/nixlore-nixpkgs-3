From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj6510dw: init at 3.0.0-1
Date: Fri, 14 Oct 2016 07:59:01 +0000
Message-ID: <19499.rc83373826@nixpkgs.nixlore.dev>
In-Reply-To: <19499.rc83155727@nixpkgs.nixlore.dev>
References: <19499@nixpkgs.nixlore.dev> <19499.rc83155727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19499#discussion_r83373826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    patchelf --set-interpreter ${pkgsi686Linux.stdenv.cc.libc.out}/lib/ld-linux.so.2 \
> +      --set-rpath $out/opt/brother/Printers/mfcj6510dw/inf:$out/opt/brother/Printers/mfcj6510dw/lpd \
> +      $out/opt/brother/Printers/mfcj6510dw/lpd/brmfcj6510dwfilter
> +    patchelf --set-interpreter ${pkgsi686Linux.stdenv.cc.libc.out}/lib/ld-linux.so.2 $out/usr/bin/brprintconf_mfcj6510dw
> +
> +    #stripping a hardcoded path.
> +    ${utillinux}/bin/hexdump -ve '1/1 "%.2X"' $out/usr/bin/brprintconf_mfcj6510dw | \
> +    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F6272257366756E63.62726d66636a36353130647766756e63000000000000000000000000000000000000000000.' | \

it would helpful for the next contributor of this package, if you add this explanation directly to the code.
