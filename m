From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Shared monitoring plugins
Date: Wed, 09 Aug 2017 09:24:27 +0000
Message-ID: <28025.rc132132441@nixpkgs.nixlore.dev>
In-Reply-To: <28025.rc131835418@nixpkgs.nixlore.dev>
References: <28025@nixpkgs.nixlore.dev> <28025.rc131835418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28025#discussion_r132132441
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29464,6 +29464,25 @@ EOF
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "pywbem";
> +      repo = "pywbem";
> +      rev = "v${version}";
> +      sha256 = "0jcwklip03xcni0dvsk9va8ilqz21g4fxwqd5kzvv91slaadfcym";
> +    };
> +    propagatedBuildInputs = with self; [ m2crypto ply pyyaml six ];
> +    doCheck = false;

That's likely because `buildPythonPackage` passes its own `checkPhase` to `stdenv.mkDerivation`.
