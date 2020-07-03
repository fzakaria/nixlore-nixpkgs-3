From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Fri, 03 Jul 2020 02:54:05 +0000
Message-ID: <85895.rc449351384@nixpkgs.nixlore.dev>
In-Reply-To: <85895.rc440263283@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.rc440263283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r449351384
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

>  Is this robust though? Will the following trigger a rebuild?

Yes, because these are different (and the first line will be rejected by `grub-install`), see https://github.com/NixOS/nixpkgs/pull/85895#discussion_r449349168.
