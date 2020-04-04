From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] junicode: update to 1.002 and correct license
Date: Sat, 04 Apr 2020 16:21:29 +0000
Message-ID: <82044.rc403487802@nixpkgs.nixlore.dev>
In-Reply-To: <82044.rc403469939@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev> <82044.rc403469939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044#discussion_r403487802
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
> @@ -1,20 +1,21 @@
>  { lib, fetchzip }:
>  
>  fetchzip {
> -  name = "junicode-0.7.8";
> +  name = "junicode-1.002";

Not only doesn't it support ‘name from pname and version’, it actually gives me an error about unexpected argument ‘version’ in fetchurl if I try. So I let-bound them instead (following the example of [agave](https://github.com/NixOS/nixpkgs/blob/260761649bd857ea73eeb6cd21c7e6c9830d7215/pkgs/data/fonts/agave/default.nix#L3).
