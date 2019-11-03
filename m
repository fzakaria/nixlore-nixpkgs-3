From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.schema: Fix
Date: Sun, 03 Nov 2019 10:16:55 +0000
Message-ID: <72690.rc341844401@nixpkgs.nixlore.dev>
In-Reply-To: <72690.rc341844077@nixpkgs.nixlore.dev>
References: <72690@nixpkgs.nixlore.dev> <72690.rc341844077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72690#discussion_r341844401
X-GitHub-Login: tobim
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

Done.
