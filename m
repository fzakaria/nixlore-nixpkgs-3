From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 0.8.0-rc2 -> 0.8.0-rc3
Date: Fri, 18 Jan 2019 09:22:21 +0000
Message-ID: <54258.rc248973478@nixpkgs.nixlore.dev>
In-Reply-To: <54258.patch.1f2a3fe04000@nixpkgs.nixlore.dev>
References: <54258@nixpkgs.nixlore.dev> <54258.patch.1f2a3fe04000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54258#discussion_r248973478
X-GitHub-Login: dotlambda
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

Remove this line.
Then, you should also update the `fetchpatch` part to use `https://github.com/Mic92/zfs/commit/10dba62167bc87852b8dab0d5e8159f10df5608f.patch`.
cc @Mic92
