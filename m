From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sun, 19 Nov 2017 06:58:48 +0000
Message-ID: <31805.rc151856411@nixpkgs.nixlore.dev>
In-Reply-To: <31805.rc151849852@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.rc151849852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151856411
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -65,7 +69,7 @@
>  sub getActiveUnits {
>      # FIXME: use D-Bus or whatever to query this, since parsing the
>      # output of list-units is likely to break.
> -    my $lines = `LANG= systemctl list-units --full --no-legend`;
> +    my $lines = `LANG= @systemd@/bin/systemctl list-units --full --no-legend`;

There are many spots in this file which use `@systemd@/bin/systemctl` already. Do you think I should switch all of them?
