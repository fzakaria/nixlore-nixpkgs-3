From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use hiPrio (fix #71300)
Date: Wed, 27 Nov 2019 19:34:19 +0000
Message-ID: <74358.rc351465634@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358#discussion_r351465634
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -116,5 +116,10 @@ in buildRustPackage rec {
>      license = with licenses; [ asl20 ];
>      maintainers = with maintainers; [ filalex77 mic92 ];
>      platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
> +
> +    /* Give alacritty a higher priority to override any `terminfo/a/alacritty*`

Possibly link the issue here that it fixes.
