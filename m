From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 10:59:36 +0000
Message-ID: <85418.rc410682927@nixpkgs.nixlore.dev>
In-Reply-To: <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r410682927
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -363,9 +356,23 @@ sub addEntry {
> [...]
> +      my $initrdSecretsPath = "$bootPath/kernels/$1-secrets";
> +      $initrd .= " $initrd-secrets";
> +      my $oldUmask = umask;
> +      # Make sure initrd is not world readable (won't work if /boot is FAT)
> +      umask 0137;
> +      my $initrdSecretsPathTemp = File::Temp::mktemp("$initrdSecretsPath.XXXXXXXX");
> +      system("$path/append-initrd-secrets", $initrdSecretsPathTemp) == 0 or die "failed to create initrd secrets\n";
> +      rename $initrdSecretsPathTemp, $initrdSecretsPath or die "failed to move initrd secrets into place\n";

I'm running into this die statement in line 371, but I'm not sure what I am doing wrong
