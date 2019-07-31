From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: fix native messaging manifest path
Date: Wed, 31 Jul 2019 05:43:24 +0000
Message-ID: <65488.rc309046298@nixpkgs.nixlore.dev>
In-Reply-To: <65488.rc309043744@nixpkgs.nixlore.dev>
References: <65488@nixpkgs.nixlore.dev> <65488.rc309043744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65488#discussion_r309046298
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
> @@ -1,27 +1,32 @@
> [...]
>      sed -i 's#COMMAND = "pass"#COMMAND = "${pass}/bin/pass"#' src/passff.py
>    '';
>  
>    installPhase = ''
> -    install -D bin/testing/passff.py $out/share/passff-host/passff.py
> -    cp bin/testing/passff.json $out/share/passff-host/passff.json
> -    substituteInPlace $out/share/passff-host/passff.json \
> +    substituteInPlace bin/$version/passff.json \

[Correct](https://github.com/passff/passff/blob/master/Makefile#L5). I tend toward using derivation variables where possible just because interpolation feels dirty and invalidates script data/strings that could otherwise stay constant, but will do - it's not like nagging feelings will make nix actually do magical memoization.
