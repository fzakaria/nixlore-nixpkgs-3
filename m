From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add tag argument
Date: Sat, 17 Nov 2018 15:14:53 +0000
Message-ID: <50492.rc234411283@nixpkgs.nixlore.dev>
In-Reply-To: <50492.rc234411236@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev> <50492.rc234411236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492#discussion_r234411283
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -283,10 +289,10 @@ with pkgs;
>        netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
>      };
>      fetcherArgs = (if fetchSubmodules
> -        then { inherit rev fetchSubmodules; url = "${baseUrl}.git"; }
> -        else ({ url = "${baseUrl}/archive/${rev}.tar.gz"; } // privateAttrs)
> +        then { inherit rev tag fetchSubmodules; url = "${baseUrl}.git"; }
> +        else ({ url = "${baseUrl}/archive/${revOrTag}.tar.gz"; } // privateAttrs)

Oh nevermind I see the difference. Isn't there still some escaping necessary, just not of the `/`?
