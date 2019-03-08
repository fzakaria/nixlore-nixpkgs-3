From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turses: Fix
Date: Fri, 08 Mar 2019 21:51:28 +0000
Message-ID: <57092.rc263942613@nixpkgs.nixlore.dev>
In-Reply-To: <57092.patch.308dfc17acd7@nixpkgs.nixlore.dev>
References: <57092@nixpkgs.nixlore.dev> <57092.patch.308dfc17acd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57092#discussion_r263942613
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/turses/default.nix b/pkgs/applications/networking/instant-messengers/turses/default.nix
> @@ -1,7 +1,9 @@
> [...]
>  with stdenv.lib;
> -with python3Packages;
> +
> +# Needs Python <3.7 for now, see https://github.com/louipc/turses/issues/4
> +with python36Packages;
> 
>  buildPythonPackage rec {
>    name = "${pname}-${version}";

```suggestion
```
