From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.schema: Fix
Date: Sun, 03 Nov 2019 10:08:49 +0000
Message-ID: <72690.rc341844077@nixpkgs.nixlore.dev>
In-Reply-To: <72690.patch.7ffb9163f5ef@nixpkgs.nixlore.dev>
References: <72690@nixpkgs.nixlore.dev> <72690.patch.7ffb9163f5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72690#discussion_r341844077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
> @@ -10,11 +10,19 @@ buildPythonPackage rec {
>      sha256 = "c9dc8f4624e287c7d1435f8fd758f6a0aabbb7eff442db9192cd46f0e2b6d959";
>    };
>  
> -  checkInputs = [ pytest ];
> +  preConfigure = ''
> +    sed -i 's/==/>=/' requirements.txt

please use substituteInPlace instead
