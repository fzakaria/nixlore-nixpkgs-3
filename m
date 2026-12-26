From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-session: fix build with flit_core 4.2.0
Date: Sat, 26 Dec 2026 20:15:49 +0000
Message-ID: <607713.rc5062598666@nixpkgs.nixlore.dev>
In-Reply-To: <607713.patch.b21df5301373@nixpkgs.nixlore.dev>
References: <607713@nixpkgs.nixlore.dev> <607713.patch.b21df5301373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607713#discussion_r5062598666
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226201549.7lyinnk_uf9Scuw5ZqGDW2bobB-udvCyUH_ftTXjDsU@z>

> diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
> @@ -23,18 +23,23 @@
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-QLtsM0MFgZbuLJPLc5/mUwyYc3bYxildNKNxOF8Z/3Y=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'flit_core<4' 'flit_core'
> +  '';

We have `pythonRelaxBuildSystem = [ "flit-core" ];` now :)
