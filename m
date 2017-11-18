From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system: make switch-to-configuration script pure
Date: Sat, 18 Nov 2017 23:58:04 +0000
Message-ID: <31805.rc151850977@nixpkgs.nixlore.dev>
In-Reply-To: <31805.rc151849852@nixpkgs.nixlore.dev>
References: <31805@nixpkgs.nixlore.dev> <31805.rc151849852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31805#discussion_r151850977
X-GitHub-Login: bjornfor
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

> Perhaps use /run/current-system/sw/bin/systemctl here.

If doing that, please add a comment above that command line saying why.
