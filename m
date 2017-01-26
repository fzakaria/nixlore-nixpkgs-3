From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Thu, 26 Jan 2017 22:02:04 +0000
Message-ID: <22179.rc98102480@nixpkgs.nixlore.dev>
In-Reply-To: <22179@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98102480
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4697,6 +4697,25 @@ in {
>      };
>    };
>  
> +  nginx-config-formatter = stdenv.mkDerivation rec {

If this is a tool and not a general Python library then its expression should be placed into its own directory. For example, `pkgs/tools/system/nginx-config-formatter` or `pkgs/tools/misc/nginx-config-formatter`.
