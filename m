From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 12:22:33 +0000
Message-ID: <77855.rc367910091@nixpkgs.nixlore.dev>
In-Reply-To: <77855@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367910091
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20380,7 +20380,7 @@ in
>      geoip = geoipWithDatabase;
>    };
>  
> -  notion = callPackage ../applications/window-managers/notion { };
> +  notion = callPackage ../applications/window-managers/notion { lua = lua5_3; };

Was this necessary? Notion should work fine with the current Nix default (5.2), I've been testing with that for months.
