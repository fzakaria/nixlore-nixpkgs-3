From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Fri, 10 Mar 2017 10:44:01 +0000
Message-ID: <23684.rc105372607@nixpkgs.nixlore.dev>
In-Reply-To: <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r105372607
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -185,6 +190,17 @@ in
> [...]
> 
> +      printersConf = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;
> +        description = ''
> +          Contents of the printers configuration file of the CUPS daemon
> +          (<filename>printers.conf</filename>). When left null, cups will use
> +          the (<filename>/etc/cupsd/printers.conf</filename>) as the configuration

Maybe `/etc/cups/` was meant here? Also CUPS will use this path anyway, it's just that the file will or won't be there.
