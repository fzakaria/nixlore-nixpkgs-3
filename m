From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Sun, 09 Dec 2018 22:12:25 +0000
Message-ID: <51797.rc240055820@nixpkgs.nixlore.dev>
In-Reply-To: <51797.r182997443@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev> <51797.r182997443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#discussion_r240055820
X-GitHub-Login: roberth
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

Is `self` not equal to `finalLib`? If equal, `finalLib` can be omitted here. If not, either the naming is not according to convention, or there's a bug somewhere.
