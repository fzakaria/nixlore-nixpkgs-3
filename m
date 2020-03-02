From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop: 1.13.0 -> 1.14.0
Date: Mon, 02 Mar 2020 21:09:59 +0000
Message-ID: <80910.rc386651576@nixpkgs.nixlore.dev>
In-Reply-To: <80910.rc386438137@nixpkgs.nixlore.dev>
References: <80910@nixpkgs.nixlore.dev> <80910.rc386438137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80910#discussion_r386651576
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
> @@ -16,11 +16,23 @@
> [...]
> +      '';
> +
>        installPhase = ''
>          mkdir $out
>          cp -r rainloop/* $out
>          rm -rf $out/data
> -        ln -s ${dataPath} $out/data
> +        echo -n "$includeScript" > $out/include.php

@dasJ, I changed the derivation according to your advice. I used `cp` to copy the file. `ln -s` was also an option but not sure if it was best practice.
