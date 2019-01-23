From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Wed, 23 Jan 2019 06:57:53 +0000
Message-ID: <53901.rc250073332@nixpkgs.nixlore.dev>
In-Reply-To: <53901.rc250069250@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev> <53901.rc250069250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#discussion_r250073332
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -190,12 +263,19 @@ def main():
> [...]
>      gens = get_generations()
>      for profile in get_profiles():
>          gens += get_generations(profile)
>      remove_old_entries(gens)
>      for gen in gens:
> -        write_entry(*gen, machine_id)
> +        if "@signed@"== "1":
> +            write_secureboot_entry(*gen, machine_id)

The secure boot could do the same if it is possible to write dedicated signature files.
