From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Tue, 05 Feb 2019 01:07:05 +0000
Message-ID: <51980.rc253707196@nixpkgs.nixlore.dev>
In-Reply-To: <51980.rc251558048@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev> <51980.rc251558048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#discussion_r253707196
X-GitHub-Login: ToxicFrog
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

`cp` won't work here because the goal is to append it to the existing CSS files, since it's not meant to completely replace the built-in CSS, just (potentially) override selected rules. I've replaced `passAsFile` and `cat` with appropriate use of `echo >>` instead.
