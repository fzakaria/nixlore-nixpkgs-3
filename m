From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Thu, 05 Jul 2018 23:21:33 +0000
Message-ID: <43069.rc200514561@nixpkgs.nixlore.dev>
In-Reply-To: <43069.patch.c48437ae9c14@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev> <43069.patch.c48437ae9c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200514561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/termtosvg/default.nix b/pkgs/tools/misc/termtosvg/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ svgwrite pyte ];
> +
> +  checkInputs = [ mock ];
> +  preCheck = "export HOME=$(mktemp -d)";
> +  postCheck = "unset HOME";
> +
> +  meta = with lib; {
> +    homepage = https://pypi.org/project/termtosvg/;

This should be https://github.com/nbedos/termtosvg and the description is missing.
