From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sloccount: Wrap shell scripts
Date: Fri, 17 May 2019 05:58:42 +0000
Message-ID: <61597.rc284986354@nixpkgs.nixlore.dev>
In-Reply-To: <61597.rc284904761@nixpkgs.nixlore.dev>
References: <61597@nixpkgs.nixlore.dev> <61597.rc284904761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61597#discussion_r284986354
X-GitHub-Login: xbreak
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

Thanks! Now I also saw that there's also an `isScript` so I'll use that I think.

Edit: I just pushed an update if you want to have a look.
