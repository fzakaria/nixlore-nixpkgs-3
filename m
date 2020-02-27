From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Thu, 27 Feb 2020 23:44:35 +0000
Message-ID: <81217.rc385434615@nixpkgs.nixlore.dev>
In-Reply-To: <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.patch.8653b7ab87e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385434615
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,44 @@
> [...]
> +  checkPhase = ''
> +    cd digitalocean
> +    python -m pytest
> +  '';
>  
>    meta = with stdenv.lib; {
>      description = "digitalocean.com API to manage Droplets and Images";
>      homepage = https://pypi.python.org/pypi/python-digitalocean;

```suggestion
    homepage = "https://pypi.python.org/pypi/python-digitalocean";
```
