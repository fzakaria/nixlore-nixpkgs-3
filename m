From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pepper: init at 0.5.0
Date: Wed, 08 Mar 2017 23:25:29 +0000
Message-ID: <23640.rc105051686@nixpkgs.nixlore.dev>
In-Reply-To: <23640.rc104952499@nixpkgs.nixlore.dev>
References: <23640@nixpkgs.nixlore.dev> <23640.rc104952499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23640#discussion_r105051686
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8751,6 +8751,8 @@ in {
>      };
>    };
>  
> +  pepper = callPackage ../development/python-modules/pepper { };

@FRidh I have eventually opted for pkgs/tools/admin/salt/pepper which seems good enough. I have also replaced `buildPythonPackage` with `buildPythonApplication`. 
As a note, I don't know how to find out the proper `mirror://pypi/` (but `github` releases works well enough).
