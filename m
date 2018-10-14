From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generators: make toPretty handle floats correctly
Date: Sun, 14 Oct 2018 14:40:47 +0000
Message-ID: <48328.rc224995188@nixpkgs.nixlore.dev>
In-Reply-To: <48328.rc224991599@nixpkgs.nixlore.dev>
References: <48328@nixpkgs.nixlore.dev> <48328.rc224991599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48328#discussion_r224995188
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -143,6 +143,7 @@ rec {
>    }@args: v: with builtins;
>      let     isPath   = v: typeOf v == "path";
>      in if   isInt      v then toString v
> +    else if isFloat    v then toString v

Done :)
