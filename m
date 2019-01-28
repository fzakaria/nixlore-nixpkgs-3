From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Mon, 28 Jan 2019 19:24:11 +0000
Message-ID: <51980.rc251558048@nixpkgs.nixlore.dev>
In-Reply-To: <51980.patch.ace4855cf699@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev> <51980.patch.ace4855cf699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#discussion_r251558048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -114,6 +116,17 @@ let
> [...]
> +      passAsFile = ["css"];
> +      css = cronCfg.extraCSS;
> +    } ''
> +    cp -a "${pkgs.munin}/etc/opt/munin/static" "$out"
> +    cd "$out"
> +    chmod -R u+w .
> +    cat "$cssPath" >> style.css
> +    cat "$cssPath" >> style-new.css

You should be able to just do `cp ${cronCfg.extraCSS} style.css` here, without the `passAsFile` thing.
