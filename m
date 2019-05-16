From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sloccount: Wrap shell scripts
Date: Thu, 16 May 2019 21:25:41 +0000
Message-ID: <61597.rc284904761@nixpkgs.nixlore.dev>
In-Reply-To: <61597.patch.d54ea3e42b75@nixpkgs.nixlore.dev>
References: <61597@nixpkgs.nixlore.dev> <61597.patch.d54ea3e42b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61597#discussion_r284904761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sloccount/default.nix b/pkgs/development/tools/misc/sloccount/default.nix
> @@ -40,6 +41,14 @@ stdenv.mkDerivation rec {
>      mkdir -p "$out/share/doc"
>    '';
>  
> +  postInstall = ''
> +    for w in "$out/bin"/*; do
> +      if [ "$(file --brief --mime-encoding $w)" != "binary" ]; then

We also have a `isELF()` function that could be used instead here.
