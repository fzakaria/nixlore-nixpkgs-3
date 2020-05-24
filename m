From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.11 -> 1.14.12
Date: Sun, 24 May 2020 19:34:17 +0000
Message-ID: <88788.rc429667801@nixpkgs.nixlore.dev>
In-Reply-To: <88788.patch.e5ad342a57bc@nixpkgs.nixlore.dev>
References: <88788@nixpkgs.nixlore.dev> <88788.patch.e5ad342a57bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88788#discussion_r429667801
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
> @@ -1,16 +1,18 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/sourceforge/${pname}/${pname}-${version}.tar.bz2";
> -    sha256 = "1i8mz6gw3qar09bscczhki0g4scj8pl58v85rp0g55r4bcq41l5v";
> +  src = fetchFromGitHub {
> +    rev = version;
> +    owner = pname;
> +    repo = pname;

```suggestion
    owner = "wesnoth";
    repo = "wesnoth";
```
repo, owner and pname are the same, but they don't necessarily change together.
