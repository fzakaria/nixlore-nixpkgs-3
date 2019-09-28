From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jotta-cli: init at 0.6.18626
Date: Sat, 28 Sep 2019 15:49:14 +0000
Message-ID: <69326.rc329315160@nixpkgs.nixlore.dev>
In-Reply-To: <69326.rc329308563@nixpkgs.nixlore.dev>
References: <69326@nixpkgs.nixlore.dev> <69326.rc329308563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69326#discussion_r329315160
X-GitHub-Login: evenbrenden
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

Ah, completely missed that, poor testing on my side.
