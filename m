From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq module: test config on system build
Date: Thu, 18 Jan 2018 19:09:41 +0000
Message-ID: <34019.rc162439830@nixpkgs.nixlore.dev>
In-Reply-To: <34019.rc162438830@nixpkgs.nixlore.dev>
References: <34019@nixpkgs.nixlore.dev> <34019.rc162438830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34019#discussion_r162439830
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -19,6 +19,22 @@ let
> [...]
> +    contain the string /etc/, but it's better than falsely rejecting a valid
> +    config file.
> +  */
> +  configChecked = pkgs.runCommand "dnsmasq-config-checked" {} ''
> +    sed '/\/etc\//d' ${dnsmasqConf} > dnsmasq.conf
> +
> +    ${dnsmasq}/bin/dnsmasq --test -C dnsmasq.conf && touch $out
> +    echo "dnsmasq config file: ${dnsmasqConf}"

`gethostname` should just return "localhost" in a sandbox build.
