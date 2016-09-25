From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: break into own package
Date: Sun, 25 Sep 2016 09:13:34 +0000
Message-ID: <18935.rc80377604@nixpkgs.nixlore.dev>
In-Reply-To: <18935.patch.9d2a8314978f@nixpkgs.nixlore.dev>
References: <18935@nixpkgs.nixlore.dev> <18935.patch.9d2a8314978f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18935#discussion_r80377604
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8504,38 +8504,8 @@ in modules // {
> [...]
> -        on mobile phones or computers.
> -      '';
> -      license = licenses.gpl3Plus;
> -      maintainers = with maintainers; [ edwtjo pSub ];
> -    };
> -  };
> +  # For backwards compatibility, please use nixpkgs.radicale instead.
> +  radicale = pkgs.radicale.override { pythonPackages = self; };

please remove this. If someone indeed was using the old package its a minor thing for them to make the change.
