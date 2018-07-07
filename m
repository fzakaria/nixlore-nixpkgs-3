From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: install shell completions
Date: Sat, 07 Jul 2018 21:00:50 +0000
Message-ID: <43143.rc200822014@nixpkgs.nixlore.dev>
In-Reply-To: <43143.patch.86d85070cad0@nixpkgs.nixlore.dev>
References: <43143@nixpkgs.nixlore.dev> <43143.patch.86d85070cad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43143#discussion_r200822014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -92,6 +92,10 @@ in buildRustPackage rec {
>      patchelf --set-rpath "${stdenv.lib.makeLibraryPath rpathLibs}" $out/bin/alacritty
>    '') + ''
>  
> +    install -D alacritty-completions.zsh "$out/share/zsh/site-functions/_alacritty"
> +    install -Dt "$out/etc/bash_completion.d" alacritty-completions.bash
> +    install -D alacritty-completions.fish "$out/share/fish/vendor_completions.d/alacritty.fish"

It really bothers me how the second line has the target as the first parameter while the others do not!
