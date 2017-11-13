From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencryptoki, pkcs11-helper, simple-tpm-pk11
Date: Mon, 13 Nov 2017 08:33:35 +0000
Message-ID: <31573.rc150471788@nixpkgs.nixlore.dev>
In-Reply-To: <31573.patch.f1ec44ec943d@nixpkgs.nixlore.dev>
References: <31573@nixpkgs.nixlore.dev> <31573.patch.f1ec44ec943d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31573#discussion_r150471788
X-GitHub-Login: Mic92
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

is it possible to replace this substitute by `makeFlags = ["DESTDIR=$(out)"];`? I have not looked at the code.
