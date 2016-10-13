From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj6510dw: init at 3.0.0-1
Date: Thu, 13 Oct 2016 07:16:29 +0000
Message-ID: <19499.rc83155727@nixpkgs.nixlore.dev>
In-Reply-To: <19499.patch.1e290ae75f09@nixpkgs.nixlore.dev>
References: <19499@nixpkgs.nixlore.dev> <19499.patch.1e290ae75f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19499#discussion_r83155727
X-GitHub-Login: RamKromberg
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

In case the technical details are keeping people from reviewing, jump over to http://string-functions.com/hex-string.aspx and verify:
2F6F70742F62726F746865722F5072696E746572732F25732F696E662F6272257366756E63
= /opt/brother/Printers/%s/inf/br%sfunc
62726d66636a36353130647766756e63000000000000000000000000000000000000000000
= brmfcj6510dwfunc

The %s is printf's string replacement. You can run gdb and find the entry point but long story short it picks up the 10th char from the file name and inserts it there.
So, _brprintconf_mfcj6510dw_ will look for _/opt/brother/Printers/f_mfcj6510dw/inf/brf_mfcj6510dwfunc_ ... I guess they internally named the binary _printconf_mfcj6510dw_ and had it in /opt in all tested systems.

I tried taking advantage of %s by naming the file with the nix-store hash but they limited the sampling to 20 chars AND the binary segfaults if executed in a read-only dir so that didn't workout at all. The next string in the struct\array is tightly packed and bound-checked so I couldn't make room without hunting for al the go-tos...

End result was to strip all the path and link everything in an mktemp dir on execution. It's just links so it's fairly cheap.
