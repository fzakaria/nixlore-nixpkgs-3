From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Sun, 27 Dec 2026 02:39:21 +0000
Message-ID: <579390.rc5064112628@nixpkgs.nixlore.dev>
In-Reply-To: <579390.patch.c52845fab715@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev> <579390.patch.c52845fab715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#discussion_r5064112628
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
> @@ -21,34 +21,48 @@ buildEnv {
> [...]
> +
> +      # Bash parses the subshell entirely before extglob is enabled. eval makes
> +      # Bash parse the command with extglob enabled.
> +      eval 'rm -f modules.!(builtin*|order*|cer)'
> +
> +      # Regenerate the depmod map files. Be sure to pass an explicit
> +      # kernel version number, otherwise depmod will use `uname -r'.
> +      depmod -b "$out" -C "$out/etc/depmod.d" -a "$kernelVersion"

I don't really see why any of this is being changed. It seems to do the same thing. The symlink check was previously handled fine by the writable check, and the unnecessary addition of the subshell has just made the extglob bit more confusing with the `eval`.
