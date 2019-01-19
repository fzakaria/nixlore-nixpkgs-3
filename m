From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Sat, 19 Jan 2019 13:41:25 +0000
Message-ID: <54258.rc249245313@nixpkgs.nixlore.dev>
In-Reply-To: <54258.rc248973478@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.rc248973478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r249245313
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -180,10 +181,10 @@ in {
> [...]
>  
>      # this package should point to a version / git revision compatible with the latest kernel release
> -    version = "0.8.0-rc2";
> +    version = "0.8.0-rc3";
>  
> -    rev = "af2e8411dacbc694b1aaf9074e68a9d12270e74c";
> -    sha256 = "0wm7x9dwrw30jnjlnz6a224h88qd6a5794pzbjsih50lqb10g2gy";
> +    rev = "9b626c126e78cdc36200b66c7cd1dc6a06cf400d";

I tried... The content didn't change, so the sha256 of the content also didn't change. It is saved to the store as a different derivation, but with the same hash.

Here, I can try it again:

```
trying https://github.com/Mic92/zfs/commit/bc29b5783da0af2c80c85126a1831ce1d52bfb69.patch                                                     |
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current                                                               |
                                 Dload  Upload   Total   Spent    Left  Speed                                                                 |
100  1280    0  1280    0     0   4076      0 --:--:-- --:--:-- --:--:--  4076                                                                |
hash mismatch in fixed-output derivation '/nix/store/hlgi8ymifwxrkba31qyjm03w6ih3fr0j-bc29b5783da0af2c80c85126a1831ce1d52bfb69.patch':        |
  wanted: sha256:1sdcr1w2jp3djpwlf1f91hrxxmc34q0jl388smdkxh5n5bpw5gzx                                                                         |
  got:    sha256:1sdcr1w2jp3djpwlf1f91hrxxmc34q0jl388smdkxh5n5bpw5gzw                                                                         |
cannot build derivation '/nix/store/02331g18cnflxd4sjq8mh5czm8cfwkp4-zfs-user-0.8.0-rc3.drv': 1 dependencies couldn't be built                
```
