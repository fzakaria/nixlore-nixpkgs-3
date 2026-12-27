From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Sun, 27 Dec 2026 02:53:27 +0000
Message-ID: <587564.rc5064158980@nixpkgs.nixlore.dev>
In-Reply-To: <587564.patch.e86230070665@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev> <587564.patch.e86230070665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#discussion_r5064158980
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -540,13 +542,24 @@ lib.makeOverridable (
>        # Delete empty directories
>        find -empty -type d -delete
>  
> -      if [[ -v modules ]]; then

ditto
