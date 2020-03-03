From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Tue, 03 Mar 2020 00:40:24 +0000
Message-ID: <81217.rc386736424@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc386031857@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc386031857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r386736424
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,54 @@
> [...]
> -  version = "1.13.2";
> +  version = "1.15.0";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0h4drpdsmk0b3rlvg6q6cz11k23w0swj1iddk7xdcw4m7r7c52kw";
> +  src = fetchFromGitHub {
> +    name = "python-digitalocean-${version}";

If we feel so strongly about changing this for fetchers derivations, this PR isn't the place to spread this. All it does is confuse contributors and divide our codebase. If we think https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f wasn't a good choice, let's change that everywhere, not just here.
