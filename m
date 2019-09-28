From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: init at 0.6.18626
Date: Sat, 28 Sep 2019 12:27:00 +0000
Message-ID: <69326.rc329308563@nixpkgs.nixlore.dev>
In-Reply-To: <69326.patch.7414c24e4a97@nixpkgs.nixlore.dev>
References: <69326@nixpkgs.nixlore.dev> <69326.patch.7414c24e4a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69326#discussion_r329308563
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jotta-cli/default.nix b/pkgs/applications/misc/jotta-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    install -D usr/bin/jotta-cli usr/bin/jottad -t $out/bin/
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/bash-completion/completions
> +    $out/bin/jotta-cli completion > $out/share/bash-completion/completions/jotta-cli.bash

Was confused for a bit there as the output doesn't include `share/`. That happens because `postInstall` isn't run automatically when overriding `installPhase`.

Anyway, we can't run `jotta-cli` before we've patched the interpreter in `postFixup`. Probably best to just create the directory in `installPhase` and run the script after patching.
