From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 08:33:26 +0000
Message-ID: <34642.rc166217323@nixpkgs.nixlore.dev>
In-Reply-To: <34642.rc166138717@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.rc166138717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166217323
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9183,24 +9187,9 @@ in {
> [...]
> -    meta = {
> -      description = "Class and tools for handling of IPv4 and IPv6 addresses and networks";
> -      homepage = https://pypi.python.org/pypi/IPy;
> -    };
> -  };
> +  IPy = callPackage ../development/python-modules/IPy { };
> +  # Alias to remove 
> +  ipy = callPackage ../development/python-modules/IPy { };

No, that's not true. The attributes are preferably the normalized names, so `ipy` in this case.
https://www.python.org/dev/peps/pep-0503/#normalized-names
