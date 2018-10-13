From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Sat, 13 Oct 2018 07:56:51 +0000
Message-ID: <48182.rc224952963@nixpkgs.nixlore.dev>
In-Reply-To: <48182.patch.0ff952dbd7f1@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev> <48182.patch.0ff952dbd7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#discussion_r224952963
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1137,6 +1137,8 @@ in {
>      enablePython = true;
>    });
>  
> +  BoltzTraP2 = callPackage ../development/python-modules/BoltzTraP2 { };

The attribute and the filename should be normalized (lowercase and with a dash instead of a underscore/point). The attribute name or `pname` should be what is needed in order to fetch the file with `fetchPypi`.
