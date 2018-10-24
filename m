From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.owslib: init at 0.17.0
Date: Wed, 24 Oct 2018 08:31:31 +0000
Message-ID: <48914.rc227689349@nixpkgs.nixlore.dev>
In-Reply-To: <48914.rc227687635@nixpkgs.nixlore.dev>
References: <48914@nixpkgs.nixlore.dev> <48914.rc227687635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48914#discussion_r227689349
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/OWSLib/default.nix b/pkgs/development/python-modules/OWSLib/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.17.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1px2nmbpbpp556kjq0ym0a7j24nbvs4w829727b2gr4a4ff86hxc";
> +  };
> +
> +  buildInputs = [ pytest ];

`pytest` is imported directly in `setup.py` so it must be there at build time, even if tests are not run. I first used `checkInputs` but have had to change it to `buildInputs` for that reason.
