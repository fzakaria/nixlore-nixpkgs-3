From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Sat, 07 Mar 2020 01:19:18 +0000
Message-ID: <80113.rc389212311@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.3138e3676b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r389212311
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/StevenBlack-hosts/default.nix b/pkgs/applications/networking/StevenBlack-hosts/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +            noupdate = true;
> +            out = ".";
> +          })
> +        }
> +    '';
> +  
> +  installPhase = ''
> +    cp hosts $out

It might be a good idea to not put this in `$out` directly, but rather `$out/share/StevenBlack-hosts/hosts`. This then also allows people to install the package with `environment.systemPackages` or so, after which the hosts file will be in `/run/current-system/sw/share/StevenBlack-hosts/hosts`
