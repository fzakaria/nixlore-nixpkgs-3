From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Temporary fix for issue #42755
Date: Fri, 06 Jul 2018 15:07:29 +0000
Message-ID: <43115.rc200682512@nixpkgs.nixlore.dev>
In-Reply-To: <43115.patch.656335cd8bd4@nixpkgs.nixlore.dev>
References: <43115@nixpkgs.nixlore.dev> <43115.patch.656335cd8bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43115#discussion_r200682512
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -59,4 +59,16 @@ rec {
>      };
>    };
>  
> +  # https://github.com/NixOS/nixpkgs/issues/42755
> +  xen-netfront_fix_mismatched_rtnl_unlock = {
> +    name = "xen-netfront_fix_mismatched_rtnl_unlock";
> +    patch = ./xen-netfront_fix_mismatched_rtnl_unlock.patch;

Instead of checking in the patches to nixpkgs you should use `fetchpatch`:
```nix
patch = fetchpatch {
  name = "xen-netfront_fix_mismatched_rtnl_unlock.patch";
  url = "https://github.com/torvalds/linux/commit/cb257783c2927b73614b20f915a91ff78aa6f3e8.patch";
  sha256 = "1288a5irvq2rhfl0aclb0lvhxwmbqp5blcdpx7d7lwz356cwx8xm";
};
```
