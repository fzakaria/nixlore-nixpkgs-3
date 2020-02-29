From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Sat, 29 Feb 2020 15:20:51 +0000
Message-ID: <81217.rc386034728@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc386031857@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc386031857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r386034728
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

I believe it's very intentional that the default name is `source` in the fetchers.
See https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f. If it makes debugging easier, you can just change it when debugging.
