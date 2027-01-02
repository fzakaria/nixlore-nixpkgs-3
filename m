From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shandy-sqlfmt: rename from sqlfmt
Date: Sat, 02 Jan 2027 16:23:47 +0000
Message-ID: <610261.rc5123259148@nixpkgs.nixlore.dev>
In-Reply-To: <610261.rc5121221062@nixpkgs.nixlore.dev>
References: <610261@nixpkgs.nixlore.dev> <610261.rc5121221062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610261#discussion_r5123259148
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -822,6 +822,7 @@ mapAliases {
>    sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
>    sqlalchemy_1_3 = throw "'sqlalchemy_1_3' has been removed because it was actually version 1.4.54"; # added 2026-07-20
>    sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
> +  sqlfmt = shandy-sqlfmt; # added 2027-01-01

Adding the bare attr is best practice afaik because we have scripts to automatically convert the bare attr to a warn, and then to a throw at specified intervals
