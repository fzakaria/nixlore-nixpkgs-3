From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-dovecot-exporter: enhance `socketPath` documentation
Date: Wed, 23 Jan 2019 21:09:12 +0000
Message-ID: <53986.rc250372819@nixpkgs.nixlore.dev>
In-Reply-To: <53986.patch.ca72dbd12570@nixpkgs.nixlore.dev>
References: <53986@nixpkgs.nixlore.dev> <53986.patch.ca72dbd12570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53986#discussion_r250372819
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix b/nixos/modules/services/monitoring/prometheus/exporters/dovecot.nix
> @@ -18,12 +18,34 @@ in
> [...]
>          Path under which the stats socket is placed.
>          The user/group under which the exporter runs,
>          should be able to access the socket in order
>          to scrape the metrics successfully.
> +
> +        Please keep in mind that the stats module has changed in
> +        <link xlink:href="https://wiki2.dovecot.org/Upgrading/2.3">Dovecot 2.3+</link> which
> +        is not <link xlink:href="https://github.com/kumina/dovecot_exporter/issues/8">incompatible with this exporter</link>.

Did you mean "is not *compatible* with this exporter"?
