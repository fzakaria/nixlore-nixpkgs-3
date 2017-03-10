From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Fri, 10 Mar 2017 13:42:40 +0000
Message-ID: <23684.rc105397966@nixpkgs.nixlore.dev>
In-Reply-To: <23684.rc105372607@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.rc105372607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r105397966
X-GitHub-Login: jraygauthier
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

ah yes, `cups` was meant. Will fix the doc. As to the behavior, as with other configuration files, as soon as the configuration is modified through the web interface, cups will move `printers.oonf` aside to `printers.conf.0`. Otherwise, cups will use the declarative file. This seems to be consistent with
the behavior of other configurations files.

It is indeed desirable to me, not sure about others. I can live with rebasing the changeset over 17.03 though as long as it is available in the next release (17.09?).
