From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmap: 1.0.11 -> 1.1
Date: Thu, 17 Aug 2017 21:23:06 +0000
Message-ID: <28314.rc133832782@nixpkgs.nixlore.dev>
In-Reply-To: <28314.patch.e573c4ad9028@nixpkgs.nixlore.dev>
References: <28314@nixpkgs.nixlore.dev> <28314.patch.e573c4ad9028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28314#discussion_r133832782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21393,21 +21393,7 @@ in {
> [...]
> -    meta = with pkgs.stdenv.lib; {
> -      homepage = "http://sqlmap.org";
> -      license = licenses.gpl2;
> -      description = "Automatic SQL injection and database takeover tool";
> -      maintainers = with stdenv.lib.maintainers; [ bennofs ];
> -    };
> -  };
> +  sqlmap = callPackage ../applications/misc/sqlmap { };

I would not leave this here. It confuses users, it will be still available as `python3Packages.sqlmap`.
We have no `aliases.nix` for `python-packages.nix` unfortunally.
