From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: break into own package
Date: Sun, 25 Sep 2016 20:58:03 +0000
Message-ID: <18935.rc80391868@nixpkgs.nixlore.dev>
In-Reply-To: <18935.rc80377604@nixpkgs.nixlore.dev>
References: <18935@nixpkgs.nixlore.dev> <18935.rc80377604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18935#discussion_r80391868
X-GitHub-Login: rycee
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

Ok, I have force pushed a new commit that removes this. I also added a note in the release notes so that it is clear for users that the package was moved and to where.
