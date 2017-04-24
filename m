From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 24 Apr 2017 21:06:44 +0000
Message-ID: <24314.rc113056441@nixpkgs.nixlore.dev>
In-Reply-To: <24314.rc112991484@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev> <24314.rc112991484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#discussion_r113056441
X-GitHub-Login: therealpxc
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

Because to do the same thing with cat one would need to explicitly use temporary files (you can't use cat to read from a file and modify the same file in-place), I think. I went with it because it was the method in place when I started working on this code. I'm aiming to replace it with a better way of handling fish configurations via Nix, but I think that work is properly out of scope for this PR. (See pending comment in the main thread for this PR)
