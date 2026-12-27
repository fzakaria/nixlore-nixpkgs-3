From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Sun, 27 Dec 2026 03:15:30 +0000
Message-ID: <579390.rc5064229254@nixpkgs.nixlore.dev>
In-Reply-To: <579390.rc5064112628@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev> <579390.rc5064112628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#discussion_r5064229254
X-GitHub-Login: beviu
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

According to https://github.com/NixOS/nixpkgs/pull/589138, the writable check doesn't do the right thing in unsandboxed builds running as root. Bash follows the symlink to the Nix store path and sees that it's writable. I haven't actually tested this failure.

Regarding the eval, my reasoning was that it would be more robust this way in case the stdenv changes. For example, if the postBuild string was pasted inside a function declaration or inside a subshell, not at top level like it is right now, then it would start to error.

Same thing for the exits. They work now because nothing important is done after postBuild but I thought it would be safer to only exit the postBuild.

With added context, do you still dislike those changes?

Also, there might be a way to replace the eval & extglob with find. Would that be better?
