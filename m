From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 03 Feb 2020 21:24:54 +0000
Message-ID: <78501.rc374349051@nixpkgs.nixlore.dev>
In-Reply-To: <78501.rc373876390@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.rc373876390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r374349051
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

I plan to move relatively quickly on this once it lands on master, but ideally would like to proceed in the incremental steps outlined in the doc to attempt to reduce merge conflicts.

Already I had to carry 1 commit over from master to resolve a merge conflict for the git-workspace tool :) 

If I change everything on staging, then for the next ~week or so contributors who send PRs to master updating Rust packages will be sending the "wrong" hashes, so I'd like to get the infra in-place first.
