From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: cleanup
Date: Fri, 17 Apr 2020 07:35:24 +0000
Message-ID: <85414.rc410044617@nixpkgs.nixlore.dev>
In-Reply-To: <85414.rc410034289@nixpkgs.nixlore.dev>
References: <85414@nixpkgs.nixlore.dev> <85414.rc410034289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85414#discussion_r410044617
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -28,28 +25,26 @@ let
> [...]
>    outputs = [ "bin" "man" "out" ];
>  
> -  excludedPackages = "integration";
> +  excludedPackages = [ "integration" ];
>  
> -  nativeBuildInputs = [ pkg-config (lib.getBin go-md2man) ];
> -  buildInputs = [ gpgme ] ++ lib.optionals stdenv.isLinux [ libgpgerror lvm2 btrfs-progs libselinux ];
> +  nativeBuildInputs = [ pkg-config go-md2man ];

Doesn't seem to change the size? `out` is empty.

I'm changing this for consistency as it isn't used anywhere else with `go-md2man` and I don't think using `lib.getBin` in `nativeBuildInputs` is correct?
