From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.phpserialize: init at 1.3
Date: Fri, 05 May 2017 05:25:23 +0000
Message-ID: <25521.rc114933567@nixpkgs.nixlore.dev>
In-Reply-To: <25521.rc114933140@nixpkgs.nixlore.dev>
References: <25521@nixpkgs.nixlore.dev> <25521.rc114933140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25521#discussion_r114933567
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8833,6 +8833,27 @@ in {
>      };
>    };
>  
> +  phpserialize = buildPythonPackage rec {

Ok. Just to make sure: I need to move this definition into `pkgs/development/python-modules/phpserialize/default.nix` and then use `callPackage` in `pkgs/top-level/python-packages.nix`? 

There are a lot of other Python libraries defined in this file. Are those just some historical remains?
