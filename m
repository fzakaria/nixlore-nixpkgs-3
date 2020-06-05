From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 05 Jun 2020 09:05:53 +0000
Message-ID: <85418.rc435789551@nixpkgs.nixlore.dev>
In-Reply-To: <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r435789551
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -363,9 +355,30 @@ sub addEntry {
> [...]
> +      my $initrdSecretsPath = "$bootPath/kernels/$initrdName-secrets";
> +
> +      mkpath(dirname($initrdSecretsPath), 0, 0755);
> +      my $oldUmask = umask;
> +      # Make sure initrd is not world readable (won't work if /boot is FAT)
> +      umask 0137;
> +      my $initrdSecretsPathTemp = File::Temp::mktemp("$initrdSecretsPath.XXXXXXXX");
> +      system("$path/append-initrd-secrets", $initrdSecretsPathTemp) == 0 or die "failed to create initrd secrets\n";

Since we might deal with fat, it would be great to also use something like syncfs here in one way or the other. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L231

It might be enough to do one syncfs at the end of the grub builder for the EFI partition.
I will open a new PR for that.
