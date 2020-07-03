From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:53:15 +0000
Message-ID: <85895.rc449351240@nixpkgs.nixlore.dev>
In-Reply-To: <85895.rc440263283@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.rc440263283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r449351240
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -572,24 +586,26 @@ sub readGrubState {
> [...]
> +my @deviceTargets = getList('devices');
>  my $prevGrubState = readGrubState();
>  my @prevDeviceTargets = split/,/, $prevGrubState->devices;
> +my @extraGrubInstallArgs = getList('extraGrubInstallArgs');
> +my @prevExtraGrubInstallArgs = @{decode_json($prevGrubState->extraGrubInstallArgs)};
> 
>  my $devicesDiffer = scalar (List::Compare->new( '-u', '-a', \@deviceTargets, \@prevDeviceTargets)->get_symmetric_difference());
> +my $extraGrubInstallArgsDiffer = scalar (List::Compare->new( '-u', '-a', \@extraGrubInstallArgs, \@prevExtraGrubInstallArgs)->get_symmetric_difference());

> This line seems to be the reason why json was used?

No, JSON is used because the `/boot/grub/state` file remembers all arguments/parameters of the last successful `install-grub` run (to avoid unnecessary installation of e.g. the GRUB MBR on every `nixos-rebuild` run, which takes a couple seconds and would make no-op rebuilds slow), and the serialisation format that the state file used so far is line-based, which worked so far because there was only 1 word on each line. But as soon as you want to serialise something into it that is a list or can even contain newlines, it gets very messy and likely incorrect, so I use JSON instead and we'll use that going forward.

Your question motivated me to rework the the way this works, full details in https://github.com/NixOS/nixpkgs/pull/85895#issuecomment-653309518.
