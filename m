From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Tue, 03 Jul 2018 19:59:18 +0000
Message-ID: <42771.rc199933255@nixpkgs.nixlore.dev>
In-Reply-To: <42771.patch.16fafe885092@nixpkgs.nixlore.dev>
References: <42771@nixpkgs.nixlore.dev> <42771.patch.16fafe885092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771#discussion_r199933255
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -257,8 +257,8 @@ with pkgs;
>      fetcherArgs = (if fetchSubmodules
>          then { inherit rev fetchSubmodules; url = "${baseUrl}.git"; }
>          else ({ url = "${baseUrl}/archive/${rev}.tar.gz"; } // privateAttrs)
> -      ) // passthruAttrs // { inherit name; };
> -  in fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; };

Actually, wouldn't it work to just use `inherit owner repo rev;` here?
