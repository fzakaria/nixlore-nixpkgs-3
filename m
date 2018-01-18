From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq module: test config on system build
Date: Thu, 18 Jan 2018 19:05:40 +0000
Message-ID: <34019.rc162438830@nixpkgs.nixlore.dev>
In-Reply-To: <34019.patch.5f334662e2ac@nixpkgs.nixlore.dev>
References: <34019@nixpkgs.nixlore.dev> <34019.patch.5f334662e2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34019#discussion_r162438830
X-GitHub-Login: Mic92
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

Are you sure, this will not break in sandbox builds? http://thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=blob;f=src/option.c;h=1a5e359b8cabd045e25db082444035649871bcc4;hb=HEAD#l4842

I see `gethostname` here for example.
