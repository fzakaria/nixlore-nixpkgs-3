From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffr: 0.1.2 -> 0.1.4
Date: Tue, 31 Mar 2020 14:03:11 +0000
Message-ID: <83866.rc400939002@nixpkgs.nixlore.dev>
In-Reply-To: <83866.patch.375cb4523289@nixpkgs.nixlore.dev>
References: <83866@nixpkgs.nixlore.dev> <83866.patch.375cb4523289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83866#discussion_r400939002
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffr/default.nix b/pkgs/tools/text/diffr/default.nix
> @@ -2,23 +2,23 @@
> [...]
> -  cargoSha256 = "17xgjk8li29b8q8p2bi56klqg0v2q0j6ich438c4p06jrszccx1f";
> +  cargoSha256 = "09yn02985yv40n9y0ipz0jmj7iqhz7l8hd3ry9ib3fyw9pyklnfa";
>  
> -  nativeBuildInputs = [];
>    buildInputs = (stdenv.lib.optional stdenv.isDarwin Security);
>  
> +  preCheck = ''
> +    export DIFFR_TESTS_BINARY_PATH=$PWD/target/release/diffr

```suggestion
    export DIFFR_TESTS_BINARY_PATH=$releaseDir/diffr
```
