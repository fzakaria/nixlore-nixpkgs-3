From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 11:12:42 +0000
Message-ID: <45497.rc212941016@nixpkgs.nixlore.dev>
In-Reply-To: <45497.rc212924128@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.rc212924128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212941016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
> +    inherit version;
> +  };
> +
> +  propagatedBuildInputs = [ setuptools wheel requests ];
> +
> +  prePatch = ''
> +    substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools",'

With python we are more bound to having only a single version in nixpkgs because of dependency propagation. However it seems that master also support setuptools newer then 34: https://github.com/pantsbuild/pex/blob/f125317bb6001ccbb56f68168bc45f947d274405/pex/version.py#L8
