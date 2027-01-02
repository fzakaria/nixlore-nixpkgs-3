From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: add tmpfs to root option
Date: Sat, 02 Jan 2027 17:13:52 +0000
Message-ID: <610514.rc5123467132@nixpkgs.nixlore.dev>
In-Reply-To: <610514.patch.e3a695e61237@nixpkgs.nixlore.dev>
References: <610514@nixpkgs.nixlore.dev> <610514.patch.e3a695e61237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610514#discussion_r5123467132
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -169,6 +169,8 @@
>  
>  - The Limine boot menu layout can now be adjusted: {option}`boot.loader.limine.expandGenerations` controls whether the generation folders start expanded, and {option}`boot.loader.limine.extraEntriesPosition` can place {option}`boot.loader.limine.extraEntries` before the generation folders.
>  
> +- {option}`boot.initrd.systemd.root` now accepts `"tmpfs"` to mount a fresh {manpage}`tmpfs(5)` as the root file system, useful together with `mount.usr=` for a volatile root combined with an immutable `/usr/`.

This is a bit sparse on information. How does relate to https://github.com/nix-community/impermanence? Do we now get this out of the box by systemd?

How does the workflow look like to persist some of the mutable state?

How is `mount.usr` useful on NixOS?

Also, needs a NixOS test, to ensure we don't break this functionality.
