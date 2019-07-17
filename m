From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Wed, 17 Jul 2019 18:40:50 +0000
Message-ID: <64997.rc304585249@nixpkgs.nixlore.dev>
In-Reply-To: <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r304585249
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -1,30 +1,34 @@
> [...]
> -
> +  catchConflicts = false;
>    # No tests in archive
>    doCheck = false;
>  
>    # We add this flag to ignore the copy installed by bootstrapped-pip
> -  installFlags = [ "--ignore-installed" ];
> +  pipInstallFlags = [ "--ignore-installed" ];

renaming is related to https://github.com/NixOS/nixpkgs/pull/64812
