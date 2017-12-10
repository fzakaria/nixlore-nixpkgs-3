From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python: rewrite requiredPythonModules to prevent stack overflows
Date: Sun, 10 Dec 2017 19:38:41 +0000
Message-ID: <32544.rc155957649@nixpkgs.nixlore.dev>
In-Reply-To: <32544.rc155957265@nixpkgs.nixlore.dev>
References: <32544@nixpkgs.nixlore.dev> <32544.rc155957265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32544#discussion_r155957649
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -91,11 +91,9 @@ let
> [...]
> -    filterNull = list: filter (x: !isNull x) list;
> -    conditionalGetRecurse = attr: condition: drv: let f = conditionalGetRecurse attr condition; in
> -      (if (condition drv) then unique [drv]++(concatMap f (filterNull(getAttr attr drv))) else []);
> -    _required = drv: conditionalGetRecurse "propagatedBuildInputs" hasPythonModule drv;
> -  in [python] ++ (unique (concatMap _required (filterNull drvs)));
> +    removeNull = list: filter (x: !isNull x) list;
> +    modules = filter hasPythonModule (removeNull drvs);
> +  in unique [python] ++ (modules ++ (flatten (catAttrs "requiredPythonModules" modules)));

In principle it can be removed. This is currently only evaluated when using `python.buildEnv`.
