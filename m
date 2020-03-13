From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Fri, 13 Mar 2020 04:37:03 +0000
Message-ID: <82183.rc392026783@nixpkgs.nixlore.dev>
In-Reply-To: <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev> <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#discussion_r392026783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  ## Need to fix test deps, relies on stestr and a few other packages that aren't available on nixpkgs
> +  #checkInputs = with python.pkgs; [ pbr testtools stestr ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/shlomif/pysol_cards;
> +    description = "allow the python developer to generate the initial deals of some PySol FC games";

```suggestion
    description = "Allow the python developer to generate the initial deals of some PySol FC games";
```
