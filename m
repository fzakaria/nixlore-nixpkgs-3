From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pymol: 2.1.0 -> 2.3.0
Date: Sat, 25 Jan 2020 10:30:54 +0000
Message-ID: <78437.rc370926185@nixpkgs.nixlore.dev>
In-Reply-To: <78437.patch.337662855748@nixpkgs.nixlore.dev>
References: <78437@nixpkgs.nixlore.dev> <78437.patch.337662855748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78437#discussion_r370926185
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -18,35 +13,44 @@ let
> [...]
>    '';
>  
>    meta = {
>      description = description;
>      homepage = https://www.pymol.org/;
> -    license = licenses.psfl;
> -    broken = true;
> +    license = lib.licenses.psfl;

```suggestion
    license = licenses.psfl;
```
Also the license seems to be outdated. It should be some king of BSD license: https://github.com/schrodinger/pymol-open-source#license
