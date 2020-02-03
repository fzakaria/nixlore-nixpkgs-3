From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 03 Feb 2020 00:53:44 +0000
Message-ID: <78501.rc373890717@nixpkgs.nixlore.dev>
In-Reply-To: <78501.rc373876390@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.rc373876390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r373890717
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchCargoTarball.nix b/pkgs/build-support/rust/fetchCargoTarball.nix
> @@ -0,0 +1,81 @@
> [...]
> +    install -D $CARGO_CONFIG $name/.cargo/config;
> +  '';
> +
> +  # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
> +  installPhase = ''
> +    tar --owner=0 --group=0 --numeric-owner --format=gnu \
> +        --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
> +        -czvf $out $name

Sounds good, I'll leave it as is then.  

This does cause a rebuild of all the Rust applications, due to the attributes shuffling around, but no `cargoSha256`s or versions are materially changed, so I've currently got it going against `master`, but I can rebase and retarget for `staging` if we prefer.
