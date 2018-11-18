From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: restart changed socket units
Date: Sun, 18 Nov 2018 05:23:22 +0000
Message-ID: <50340.rc234429584@nixpkgs.nixlore.dev>
In-Reply-To: <50340.patch.e4cba5a10eb5@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev> <50340.patch.e4cba5a10eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340#discussion_r234429584
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -229,7 +229,17 @@ sub fingerprintUnit {
> [...]
>                  recordUnit($reloadListFile, $unit);
> -            } elsif ($unit =~ /\.socket$/ || $unit =~ /\.path$/ || $unit =~ /\.slice$/) {
> +            } elsif ($unit =~ /\.socket$/) {
> +                my $unitInfo = parseUnit($newUnitFile);
> +                # If a socket unit has been changed, the corresponding
> +                # service unit has to be stopped before the socket can
> +                # be restarted.
> +                my $serviceUnit = $unitInfo->{'Unit'} // "$baseName.service";

What happens for services like openssh (when socket activation is turned on), where `sshd.socket` sets `Accept=true` and so sshd instances are spawned from the `sshd@.service` template, but there is no single `sshd.service` running?
IMO we should make sure to keep the [current behavior](https://github.com/NixOS/nixpkgs/issues/43341) that helps avoid accidental lockouts:
- when socket activation is not on, the running (single) sshd is not restarted to avoid potentially dropping the connection used to run `switch-to-configuration`
- with socket activation on, new connections will reflect the new configuration but existing connections are left alone

I'd appreciate some comments here, and perhaps a NixOS test.
