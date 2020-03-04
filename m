From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exult: 1.4.9rc1 -> 1.5.0git
Date: Wed, 04 Mar 2020 08:11:43 +0000
Message-ID: <74962.rc387504354@nixpkgs.nixlore.dev>
In-Reply-To: <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
References: <74962@nixpkgs.nixlore.dev> <74962.patch.e3d7877cec4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74962#discussion_r387504354
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/exult/default.nix b/pkgs/games/exult/default.nix
> @@ -12,35 +12,30 @@ let
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/exult/${name}.tar.gz";
> -    sha256 = "0a03a2l3ji6h48n106d4w55l8v6lni1axniafnvvv5c5n3nz5bgd";
> +  src = fetchFromGitHub {
> +    owner = "exult";
> +    repo = "exult";
> +    rev = "b727abfffc08a54e528bc1194d0de8562d18d74e";

So what's up with their releases names: https://github.com/exult/exult/releases ?

It seems to me they use the releases names to imply what major changes were done in that release. Hence, I'd switch to a date based `version = ` and download whatever they count as a release.
