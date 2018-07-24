From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: add terminfo and man
Date: Tue, 24 Jul 2018 21:40:44 +0000
Message-ID: <43814.rc204920620@nixpkgs.nixlore.dev>
In-Reply-To: <43814.patch.1af7a8357677@nixpkgs.nixlore.dev>
References: <43814@nixpkgs.nixlore.dev> <43814.patch.1af7a8357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43814#discussion_r204920620
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -96,6 +102,14 @@ in buildRustPackage rec {
>      install -D alacritty-completions.bash "$out/etc/bash_completion.d/alacritty-completions.bash"
>      install -D alacritty-completions.fish "$out/share/fish/vendor_completions.d/alacritty.fish"
>  
> +    install -dm 755 "$out/share/man/man1"
> +    gzip -c alacritty.man > "$out/share/man/man1/alacritty.1.gz"
> +
> +    install -dm 755 "$terminfo/usr/share/terminfo/a/"
> +    tic -x -o "$terminfo/usr/share/terminfo" alacritty.info

Should be just `$terminfo/share/terminfo`
