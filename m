From: "InfoTeddy" <InfoTeddy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Thu, 30 Dec 2021 07:29:33 +0000
Message-ID: <79068.rc776600451@nixpkgs.nixlore.dev>
In-Reply-To: <79068.rc532156204@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev> <79068.rc532156204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#discussion_r776600451
X-GitHub-Login: InfoTeddy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      data file (data.zip) as it is not released freely.
> +      Once you have downloaded the file, place it in your current
> +      directory, use the following command and re-run the installation:
> +      nix-prefetch-url file://\$PWD/data.zip
> +    '';
> +  } else fetchurl {
> +    # the data file for the free Make and Play edition
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;

`data.zip` has never changed since it was first introduced in 2014. Due to compatibility and the fact that this is an 11-year-old game, it probably won't ever be changed either. (But new zips will probably be introduced.)
