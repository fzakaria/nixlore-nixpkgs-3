From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 22 Jan 2019 14:42:18 +0000
Message-ID: <53901.rc249806889@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc249714698@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc249714698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r249806889
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -190,12 +263,19 @@ def main():
>      mkdir_p("@efiSysMountPoint@/efi/nixos")
>      mkdir_p("@efiSysMountPoint@/loader/entries")
>  
> +    if @signed@ == 1:

This is probably the ugliest part of the whole PR. I'll improve it to make it more clear.
