From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Sun, 27 Dec 2026 02:53:24 +0000
Message-ID: <587564.rc5064158830@nixpkgs.nixlore.dev>
In-Reply-To: <587564.patch.e86230070665@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev> <587564.patch.e86230070665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#discussion_r5064158830
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -477,9 +477,11 @@ lib.makeOverridable (
>  
>        ln -s "$buildRoot/vmlinux" "$dev/"
>  
> -      if [[ -v modules ]]; then
> -        unlink $modules/lib/modules/${modDirVersion}/build
> -      fi
> +      ${lib.optionalString isModular ''
> +        if [[ -v modules ]]; then

Should this condition just be dropped now?
