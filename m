From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: restart changed socket units
Date: Thu, 21 Nov 2019 16:53:38 +0000
Message-ID: <73871.rc349201900@nixpkgs.nixlore.dev>
In-Reply-To: <73871.patch.89806e95363f@nixpkgs.nixlore.dev>
References: <73871@nixpkgs.nixlore.dev> <73871.patch.89806e95363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73871#discussion_r349201900
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -214,7 +214,17 @@ sub fingerprintUnit {
> [...]
>                  $unitsToReload{$unit} = 1;
>                  recordUnit($reloadListFile, $unit);
> -            } elsif ($unit =~ /\.socket$/ || $unit =~ /\.path$/ || $unit =~ /\.slice$/) {
> +            } elsif ($unit =~ /\.socket$/) {
> +                my $unitInfo = parseUnit($newUnitFile);
> +                # If a socket unit has been changed, the corresponding
> +                # service unit has to be stopped before the socket can
> +                # be restarted.

```suggestion
                # be restarted. Service unit will be started automatically by the socket.
```
