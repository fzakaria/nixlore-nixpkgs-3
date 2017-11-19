From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sun, 19 Nov 2017 08:55:16 +0000
Message-ID: <31805.rc151858566@nixpkgs.nixlore.dev>
In-Reply-To: <31805.rc151849852@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.rc151849852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151858566
X-GitHub-Login: dezgeg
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

AFAICT all of them (except one `systemd-escape` call, which presumably doesn't need to contact the daemon anyway) are run for the purposes of talking to the upgraded systemd, so those ones should be correct.

Although, at that point the activation script has been run and changed `/run/current-system` to point to the new system (incl. the new systemd), so theoretically it would still work. But sounds somewhat magical to me.
