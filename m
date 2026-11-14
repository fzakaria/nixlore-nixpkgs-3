From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:34:54 +0000
Message-ID: <587965.rc4574670675@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4574590092@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4574590092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574670675
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114163454.sSu42YzUWD7uEoX_oH2rMNCaPDRESzIBz7oHq5wY1d0@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -583,6 +564,8 @@
>  
>  - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
>  
> +- [boot.binfmt.registrations](#opt-boot.binfmt.registrations) accepts `recognitionType = "bpf"` for the bpf-backed binfmt_misc handlers added in Linux 7.3, loaded through [boot.binfmt.bpfHandlers](#opt-boot.binfmt.bpfHandlers). [boot.binfmt.relocatable.enable](#opt-boot.binfmt.relocatable.enable) uses them to run relocatable executables whose ELF loader or `#!` interpreter is given relative to the executable as `$ORIGIN/...`.

You mean the shebang and the PT_INTERP? I can split those two but there's a lot of common code; I can rework into multiple commits.
