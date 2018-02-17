From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: refactoring dependency paths
Date: Sat, 17 Feb 2018 12:50:44 +0000
Message-ID: <34867.rc168921219@nixpkgs.nixlore.dev>
In-Reply-To: <34867.rc168917005@nixpkgs.nixlore.dev>
References: <34867@nixpkgs.nixlore.dev> <34867.rc168917005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34867#discussion_r168921219
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/memo/default.nix b/pkgs/applications/misc/memo/default.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/{bin,share/man/man1,share/bash-completion/completions}
> +    substituteInPlace memo \
> +      --replace "ack " "${ag}/bin/ag " \
> +      --replace "tree" "${tree}/bin/tree "

No it was not intentional. I fixed it.
