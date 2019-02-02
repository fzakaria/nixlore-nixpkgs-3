From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sat, 02 Feb 2019 09:46:46 +0000
Message-ID: <50234.rc253260292@nixpkgs.nixlore.dev>
In-Reply-To: <50234.patch.6156de64fe61@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev> <50234.patch.6156de64fe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#discussion_r253260292
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -353,6 +354,7 @@ sub in {
>      my $fsType = $fields[$n];
>      my $device = $fields[$n + 1];
>      my @superOptions = split /,/, $fields[$n + 2];
> +    $device =~ s/\\040/ /g; # account for devices with spaces in the name (\040 is the escape character)

Are you sure device names can also have these special characters? At least the `fstab` manpage only mentions it for mount points.
