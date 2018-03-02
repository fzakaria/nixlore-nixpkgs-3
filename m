From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Hangups at 0.4.4
Date: Fri, 02 Mar 2018 00:42:53 +0000
Message-ID: <36189.rc171738455@nixpkgs.nixlore.dev>
In-Reply-To: <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev> <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189#discussion_r171738455
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      ];
> +      doCheck = false;
> +      name = "MechanicalSoup-0.6.0";
> +    }; 
> +  };
> +  pythonPackages = (python3.override { inherit packageOverrides;}).pkgs;
> +
> +in python3.pkgs.buildPythonPackage rec {

`pythonPackages.buildPythonApplication`
