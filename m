From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update pypi2nix
Date: Sun, 27 Oct 2019 08:18:56 +0000
Message-ID: <72052.rc339330456@nixpkgs.nixlore.dev>
In-Reply-To: <72052.patch.0f3091de2d2b@nixpkgs.nixlore.dev>
References: <72052@nixpkgs.nixlore.dev> <72052.patch.0f3091de2d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72052#discussion_r339330456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
> @@ -1,107 +1,24 @@
> [...]
> -  '';
> -
> -  meta = {
> -    homepage = https://github.com/garbas/pypi2nix;
> -    description = "A tool that generates nix expressions for your python packages, so you don't have to.";
> -    maintainers = with stdenv.lib.maintainers; [ ];
> -  };
> +  checkPhase = "pytest unittests -m 'not nix'";

`${python.interpreter}`
