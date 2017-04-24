From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 24 Apr 2017 16:19:41 +0000
Message-ID: <24314.rc112991484@nixpkgs.nixlore.dev>
In-Reply-To: <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev> <24314.patch.52d8f1bc1c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#discussion_r112991484
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -70,14 +70,21 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + ''
> +    tee -a $out/share/fish/preinit-env.fish << EOF
> +    # source NixOS preinit-env
> +    test -e /etc/fish/preinit-env.fish
> +    and source /etc/fish/preinit-env.fish
>      EOF
> +  '' + ''
> +    tee -a $out/share/fish/__fish_build_paths.fish < ${./__fish_build_paths.suffix.fish}

Why is tee used in both cases and not `cat`?
