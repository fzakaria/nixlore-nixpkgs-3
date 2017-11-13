From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencryptoki, pkcs11-helper, simple-tpm-pk11
Date: Mon, 13 Nov 2017 09:53:16 +0000
Message-ID: <31573.rc150489209@nixpkgs.nixlore.dev>
In-Reply-To: <31573.rc150471788@nixpkgs.nixlore.dev>
References: <31573@nixpkgs.nixlore.dev> <31573.rc150471788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31573#discussion_r150489209
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/opencryptoki/default.nix b/pkgs/tools/security/opencryptoki/default.nix
> @@ -1,38 +1,41 @@
> [...]
> -    sh bootstrap.sh --prefix=$out
> +  postPatch = ''
> +    substituteInPlace configure.ac \
> +      --replace "usermod" "true" \
> +      --replace "groupadd" "true" \
> +      --replace "chmod" "true" \
> +      --replace "chgrp" "true"
> +    substituteInPlace usr/lib/Makefile.am --replace "DESTDIR" "out"

It's what the previous definition was doing but it is actually needed only for installing "/etc/ld.so.conf.d/opencryptoki-xxx.conf" under $out.
Using `DESTDIR=$(out)` messes up the the arborescence of everything else (it installs under /nix/store/hash-opencryptoki/nix/store/hash-opencryptoki ...) and you end up with having to do that ugly `cp -r $out/$out/* $out` in postInstall.

~~Plus I'm pretty sure the path in .la files were wrong. I'd have to double-check on that.~~ no they are good
