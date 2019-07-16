From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 16 Jul 2019 21:15:09 +0000
Message-ID: <64931.rc304122650@nixpkgs.nixlore.dev>
In-Reply-To: <64931.rc304112617@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.rc304112617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r304122650
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -1,103 +1,130 @@
> [...]
> -    platforms = [ "x86_64-linux" ];
> +    downloadPage = https://wire.com/download/;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ toonn worldofpeace ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
>    };
> -}
> +} // (if stdenv.isDarwin then darwin else linux))

I refactored this. Should I submit an issue for the electron package? That's where I got the construction.
