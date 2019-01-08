From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zfec: patch out argparse dependency
Date: Tue, 08 Jan 2019 08:42:12 +0000
Message-ID: <53616.rc245913280@nixpkgs.nixlore.dev>
In-Reply-To: <53616.patch.6a65250e4011@nixpkgs.nixlore.dev>
References: <53616@nixpkgs.nixlore.dev> <53616.patch.6a65250e4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53616#discussion_r245913280
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zfec/default.nix b/pkgs/development/python-modules/zfec/default.nix
> @@ -18,7 +17,12 @@ buildPythonPackage rec {
>    };
>  
>    buildInputs = [ setuptoolsDarcs ];
> -  propagatedBuildInputs = [ pyutil argparse ];
> +  propagatedBuildInputs = [ pyutil ];
> +
> +  # argparse is in the stdlib but zfec doesn't know that.
> +  patchPhase = ''

postPatch
