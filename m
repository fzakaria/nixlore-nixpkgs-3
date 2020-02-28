From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-evolve: init at 9.2.2
Date: Fri, 28 Feb 2020 20:34:47 +0000
Message-ID: <81158.rc385909808@nixpkgs.nixlore.dev>
In-Reply-To: <81158.rc385425152@nixpkgs.nixlore.dev>
References: <81158@nixpkgs.nixlore.dev> <81158.rc385425152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81158#discussion_r385909808
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-evolve/default.nix b/pkgs/development/python-modules/hg-evolve/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "9.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08bjrgxv8zrrz5xxydzkjl4a8cw3g62nmzfnvdzxxcrf1c96qw76";
> +  };
> +
> +  doCheck = false;

I thought there would be an issue passing in mercurial since its packaged with `buildPythonApplication`, turns out no issue though.
