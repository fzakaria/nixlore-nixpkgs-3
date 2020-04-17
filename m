From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 17 Apr 2020 14:00:27 +0000
Message-ID: <85418.rc410242556@nixpkgs.nixlore.dev>
In-Reply-To: <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r410242556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -363,9 +356,23 @@ sub addEntry {
> [...]
>      my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
> -    if ($extraInitrd) {
> -        $initrd .= " " .$extraInitrdPath->path;
> +
> +    # Include second initrd with secrets
> +    if ($initrdSecrets) {
> +      # Get last element of path
> +      $initrd =~ /\/([^\/]+)$/;

I think perl also has a proper basename function in its stdlib.
