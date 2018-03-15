From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: Enable building on Darwin
Date: Thu, 15 Mar 2018 00:55:56 +0000
Message-ID: <37046.rc174652401@nixpkgs.nixlore.dev>
In-Reply-To: <37046.patch.6c419c215cfe@nixpkgs.nixlore.dev>
References: <37046@nixpkgs.nixlore.dev> <37046.patch.6c419c215cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37046#discussion_r174652401
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20076,29 +20076,7 @@ EOF
> [...]
> -      EOF
> -    '';
> -
> -    postInstall = ''
> -      rm -rf $out/xgboost
> -    '';
> -  };
> +  xgboost = callPackage ../development/python-modules/xgboost { };

...and pass it as `xgboost = pkgs.xgboost` here.
