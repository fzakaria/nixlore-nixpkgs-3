From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: new and updates
Date: Wed, 06 Sep 2017 13:44:30 +0000
Message-ID: <29017.rc137270853@nixpkgs.nixlore.dev>
In-Reply-To: <29017.patch.845f6fbf7aa3@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev> <29017.patch.845f6fbf7aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017#discussion_r137270853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -26812,39 +26763,7 @@ EOF
> [...]
> -    meta = with stdenv.lib; {
> -      description = "Terminal based YouTube player and downloader";
> -      homepage = http://github.com/np1/mps-youtube;
> -      license = licenses.gpl3;
> -      maintainers = with maintainers; [ odi ];
> -    };
> -  };
> +  mps-youtube = callPackage ../applications/video/mps-youtube { };

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
