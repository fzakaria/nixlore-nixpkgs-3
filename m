From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: restart changed socket units
Date: Wed, 02 Jan 2019 19:23:16 +0000
Message-ID: <50340.rc244827979@nixpkgs.nixlore.dev>
In-Reply-To: <50340.rc234429584@nixpkgs.nixlore.dev>
References: <50340@nixpkgs.nixlore.dev> <50340.rc234429584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50340#discussion_r244827979
X-GitHub-Login: fpletz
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

OpenSSH always forks every new connection into new process that is not part of the main processes process group so systemd will not kill SSH connections. This should be safe and was before the regression mentioned was introduced that made it not restart on config changes.

In case of socket-activation, there is a `ssh@` meta-service whose instances won't be restarted with these changes.

I will definitely add another test for OpenSSh though. Better safe than sorry.
