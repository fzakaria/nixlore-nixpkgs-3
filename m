From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: fetch src tarball instead of git in update script
Date: Wed, 23 Dec 2026 21:39:28 +0000
Message-ID: <606630.rc5038931147@nixpkgs.nixlore.dev>
In-Reply-To: <606630.patch.990ad45b9c59@nixpkgs.nixlore.dev>
References: <606630@nixpkgs.nixlore.dev> <606630.patch.990ad45b9c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606630#discussion_r5038931147
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223213928.oQ8gZWQB4uEv2Z7zkDiELZN_FI3n0_-uEBn0TS-S-NY@z>

> diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
> @@ -113,5 +102,8 @@ def read_file(relpath):
>              break
>      old_version, old_suffix = read_file('zen-kernels.nix')
>      if old_version != zen_version or old_suffix != zen_suffix:
> -        zen_hash = nix_prefetch_git('https://github.com/zen-kernel/zen-kernel.git', zen_tag)
> +        zen_hash = nix_prefetch_url(
> +            f"https://github.com/zen-kernel/zen-kernel/archive/{zen_tag}.tar.gz",

~~Might want to have this pick up GITHUB_TOKEN from env to avoid rate limits?~~

Sorry, not actually needed here.
