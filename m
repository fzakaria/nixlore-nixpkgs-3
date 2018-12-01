From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 6.3.2 -> 6.5.1
Date: Sat, 01 Dec 2018 11:51:12 +0000
Message-ID: <51225.rc238061292@nixpkgs.nixlore.dev>
In-Reply-To: <51225.rc238038642@nixpkgs.nixlore.dev>
References: <51225@nixpkgs.nixlore.dev> <51225.rc238038642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51225#discussion_r238061292
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kibana/default.nix b/pkgs/development/tools/misc/kibana/default.nix
> @@ -47,6 +47,14 @@ in stdenv.mkDerivation rec {
> [...]
>    };
> 
> +  # Kibana specifies it specifically needs nodejs 8.11.4 but nodejs in nixpkgs is at 8.12.0.
> +  # The <nixpkgs/nixos/tests/elk.nix> test succeeds with this newer version so lets just
> +  # disable the version check.
> +  postPatch = ''
> +    sed -i 's|currentVersion === requiredVersion|true|' \
> +      src/setup_node_env/node_version_validator.js

Done.
