From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move stdenvCross and customStdenv to pkgs/stdenv
Date: Wed, 02 Nov 2016 21:49:44 +0000
Message-ID: <20108.rc86250580@nixpkgs.nixlore.dev>
In-Reply-To: <20108.patch.ea7bf0226825@nixpkgs.nixlore.dev>
References: <20108@nixpkgs.nixlore.dev> <20108.patch.ea7bf0226825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20108#discussion_r86250580
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -77,14 +73,19 @@ let
> [...]
> +      inherit system bootStdenv crossSystem config platform lib nixpkgsFun pkgs;
> +    };
>  
>    allPackages = self: super:
> -    let res = import ./all-packages.nix topLevelArguments res self;
> +    let res = import ./all-packages.nix
> +          { inherit system noSysDirs config crossSystem platform lib nixpkgsFun; }
> +          res self;

Indenting by 6 spaces without lining up to something seems odd.
