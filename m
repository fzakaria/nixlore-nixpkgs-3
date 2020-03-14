From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 05:58:44 +0000
Message-ID: <82537.rc392560296@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392558916@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392558916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392560296
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "19cc4f8b8ecfdc16136d8489a1c2b899f556fda7";
> +    sha256 = "0kcf3mz7fs15dm1dnkvrmdkm3agrl1zlg9ngb7cwfmvkkw1rkl6i";
> +  };
> +

Makes sense :+1: 

Updated the PR.

Before:
```
λ NIX_PATH=nixpkgs=/home/martin/Code/personal/nixpkgs nix-shell -p tailscale --run 'ldd `which tailscale`'
        linux-vdso.so.1 (0x00007ffe00ffd000)
        libpthread.so.0 => /nix/store/4552zjr164h964cxq8iw5zgnlcx1vwbl-glibc-2.30/lib/libpthread.so.0 (0x00007f332e8ae000)
        libc.so.6 => /nix/store/4552zjr164h964cxq8iw5zgnlcx1vwbl-glibc-2.30/lib/libc.so.6 (0x00007f332e6ef000)
        /nix/store/4552zjr164h964cxq8iw5zgnlcx1vwbl-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/4552zjr164h964cxq8iw5zgnlcx1vwbl-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f332e8d1000)
```

After:
```
λ NIX_PATH=nixpkgs=/home/martin/Code/personal/nixpkgs nix-shell -p tailscale --run 'ldd `which tailscale`'
        not a dynamic executable
```
