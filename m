From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.27 -> 1.29
Date: Fri, 14 Sep 2018 13:41:14 +0000
Message-ID: <46647.rc217716329@nixpkgs.nixlore.dev>
In-Reply-To: <46647.patch.ffafe959ee30@nixpkgs.nixlore.dev>
References: <46647@nixpkgs.nixlore.dev> <46647.patch.ffafe959ee30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46647#discussion_r217716329
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -105,6 +105,11 @@ stdenv.mkDerivation {
>      # On Hydra: `TcpListener::bind(&addr)`: Address already in use (os error 98)'
>      sed '/^ *fn fast_rebind()/i#[ignore]' -i src/libstd/net/tcp.rs
>  
> +    # https://github.com/rust-lang/rust/issues/39522
> +    echo removing gdb-version-sensitive tests...
> +    find src/test/debuginfo -type f -execdir grep -q ignore-gdb-version '{}' \; -print -delete
> +    rm src/test/debuginfo/{borrowed-c-style-enum.rs,c-style-enum-in-composite.rs,gdb-pretty-struct-and-enums-pre-gdb-7-7.rs,generic-enum-with-different-disr-sizes.rs}

Agreed, it is not super critical for us and I don't feel like we would be in the position to fix this anyway.
