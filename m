From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Mon, 23 Sep 2019 22:36:15 +0000
Message-ID: <68321.rc327359368@nixpkgs.nixlore.dev>
In-Reply-To: <68321.rc326861678@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev> <68321.rc326861678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#discussion_r327359368
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -35,6 +35,11 @@ buildPythonPackage rec {
>  
>    patches = [ ./setup.patch ];
>  
> +  # LICENCE.md gets propagated without this, causing collisions
> +  postInstall = ''
> +    rm $out/LICENSE.md
> +  '';

Thanks for the explanation. It's curious that `requests-async` and `httpcore` also suffer from the same issue (both in this PR as well). But as long as it's not a widespread issue I guess it's ok to leave the postInstall here.
