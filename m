From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nixUnstable + nixFlakes, remove nix1
Date: Sat, 04 Apr 2020 02:14:44 +0000
Message-ID: <84214.rc403410386@nixpkgs.nixlore.dev>
In-Reply-To: <84214.patch.b23f697b0000@nixpkgs.nixlore.dev>
References: <84214@nixpkgs.nixlore.dev> <84214.patch.b23f697b0000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84214#discussion_r403410386
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -75,6 +76,11 @@ common =
>              patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib $out/lib/libboost_thread.so.*
>            ''}
>          '' +
> +        # Unpack the Rust crates.
> +        ''
> +          tar xvf ${crates} -C nix-rust/

You probably already know this, but: since `crates` can be `null`, there should be a check here.
