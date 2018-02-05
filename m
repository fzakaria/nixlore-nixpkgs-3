From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Mon, 05 Feb 2018 22:53:53 +0000
Message-ID: <34642.rc166138717@nixpkgs.nixlore.dev>
In-Reply-To: <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev> <34642.patch.0725d666d6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#discussion_r166138717
X-GitHub-Login: dotlambda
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

What's wrong with the old name? Most attributes in Nixpkgs are lowercase.
