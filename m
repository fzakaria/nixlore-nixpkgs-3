From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Mon, 15 Jun 2020 15:33:06 +0000
Message-ID: <85895.rc440263283@nixpkgs.nixlore.dev>
In-Reply-To: <85895.patch.a90ae331ecc3@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev> <85895.patch.a90ae331ecc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#discussion_r440263283
X-GitHub-Login: OmnipotentEntity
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

This line seems to be the reason why json was used?  Is this robust though?  Will the following trigger a rebuild?

```
extraGrubInstallArgs = [ "--arg1=foo --arg2=bar" ];
prevExtraGrubInstallArgs = [ "--arg1=foo" "--arg2=bar" ];
```
