From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferm: 2.5.0 -> 2.5.1
Date: Mon, 13 Apr 2020 17:30:35 +0000
Message-ID: <85164.rc407604929@nixpkgs.nixlore.dev>
In-Reply-To: <85164.patch.50e09a7f35de@nixpkgs.nixlore.dev>
References: <85164@nixpkgs.nixlore.dev> <85164.patch.50e09a7f35de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85164#discussion_r407604929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ferm/default.nix b/pkgs/tools/networking/ferm/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "2.4.1";
> +  version = "2.5.1";
>    pname = "ferm";
>  
>    src = fetchurl {
> -    url = "http://ferm.foo-projects.org/download/2.4/ferm-${version}.tar.xz";
> -    sha256 = "1fv8wk513yysp4q0i65rl2m0hg2lxwwgk9ppprsca1xcxrdpsvwa";
> +    url = "http://ferm.foo-projects.org/download/2.5/ferm-${version}.tar.xz";

to future proof this
```suggestion
    url = "http://ferm.foo-projects.org/download/${lib.versions.majorMinor version}/ferm-${version}.tar.xz";
```
