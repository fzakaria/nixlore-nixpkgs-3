From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Sun, 09 Dec 2018 23:24:48 +0000
Message-ID: <51797.rc240058997@nixpkgs.nixlore.dev>
In-Reply-To: <51797.rc240055820@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev> <51797.rc240055820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#discussion_r240058997
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -29,7 +32,7 @@ let
>      versions = callLibs ./versions.nix;
>  
>      # module system
> -    modules = callLibs ./modules.nix;
> +    modules = import ./modules.nix  { lib = self; inherit finalLib; }; # module argument needs the final lib

No they are not equal, `self` refers to the original lib and `finalLib` refers to the potentially extended lib. Only when there has been no overlay specified via `lib-overlay` in `NIX_PATH` will they be equal (see the definition of `finalLib`).
