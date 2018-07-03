From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: add floats
Date: Tue, 03 Jul 2018 21:04:47 +0000
Message-ID: <42938.rc199949336@nixpkgs.nixlore.dev>
In-Reply-To: <42938.rc199947371@nixpkgs.nixlore.dev>
References: <42938@nixpkgs.nixlore.dev> <42938.rc199947371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42938#discussion_r199949336
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -177,21 +177,24 @@ rec {
> [...]
> +      if isAttrs x  then attrs ind x else
> +      if isFloat x  then float ind x else
>        abort "generators.toPlist: should never happen (v = ${v})";
> 
>      literal = ind: x: ind + x;
> 
>      bool = ind: x: literal ind  (if x then "<true/>" else "<false/>");
> -    int = ind: x: literal ind "<integer>${toString x}</integer>";

Really? I'll see what happens but I thought that ${} would convert it to a string automatically.
