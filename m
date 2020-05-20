From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: various
Date: Wed, 20 May 2020 22:49:41 +0000
Message-ID: <88431.rc428351228@nixpkgs.nixlore.dev>
In-Reply-To: <88431.rc428033280@nixpkgs.nixlore.dev>
References: <88431@nixpkgs.nixlore.dev> <88431.rc428033280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88431#discussion_r428351228
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -34,3 +34,9 @@ indent_size = 2
>  # Match perl/python/shell scripts, set indent width of four
>  [*.{pl,py,sh}]
>  indent_size = 4
> +
> +# Disable for auto-generated hackage2nix file
> +[pkgs/development/haskell-modules/hackage-packages.nix]

Apart from not having final newlines they seem fine.

Some of the generated json files (`node-packages-*.json`, `recipes-archive-melpa.json`) will probably need to be excluded if we end up adding `json`.
