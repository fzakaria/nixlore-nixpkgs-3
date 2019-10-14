From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Mon, 14 Oct 2019 17:11:47 +0000
Message-ID: <70982.rc334579878@nixpkgs.nixlore.dev>
In-Reply-To: <70982.patch.387b8c3b1d19@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.patch.387b8c3b1d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334579878
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -1,36 +1,32 @@
> [...]
>    pname = "pwntools";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "09a7yhsyqxb4xf2r6mbn3p5zx1wp89lxq7lj34y4zbin6ns5929s";
> +  src = fetchFromGitHub {
> +    owner = "Gallopsled";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
