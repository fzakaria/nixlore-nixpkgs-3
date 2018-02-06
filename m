From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:49:20 +0000
Message-ID: <34645.rc166192596@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.af6b756d984b@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.af6b756d984b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166192596
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -1,11 +1,33 @@
> [...]
> +    sha256 = "12qm82id7zys92a1qh2l1qf2wqgq6jr4qlbjmqyfffz3s3nhfd61";
> +  };
> +  tree_h = fetchurl {
> +    url = "http://git.alpinelinux.org/cgit/aports/plain/main/libc-dev/sys-tree.h";
> +    sha256 = "14igk6k00bnpfw660qhswagyhvr0gfqg4q55dxvaaq7ikfkrir71";
> +  };
>  
> +  cross = if buildPlatform != hostPlatform then hostPlatform else null;

Not a fan of these sorts of cross args. glibc is a bad derivation style!
