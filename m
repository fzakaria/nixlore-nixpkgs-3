From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 02 Feb 2020 18:11:02 +0000
Message-ID: <78501.rc373864404@nixpkgs.nixlore.dev>
In-Reply-To: <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r373864404
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/README.md b/pkgs/build-support/rust/README.md
> @@ -0,0 +1,45 @@
> [...]
> +   false) to `legacyCargoFetcher` (default true), which switches the fetcher
> +   implementation used. Replace `verifyCargoDeps = true;` with
> +   `legacyCargoFetcher = false;` in Rust applications.
> +
> +2. Send a treewide Rust PR that sets `legacyCargoFetcher = true;` in all Rust
> +   applications not using this (which is ~200 of them), with a note to
> +   maintainers to delete if updating the package. Change the default in
> +   `buildRustPackage` to false.

I think the actual implementation is relatively straightforward and the advantages are clear, but I could foresee this causing git merge conflict hell for maintainers.  As implemented here and discussed I think this provides the easiest/clearest way for maintainers to resolve cherry-pick conflicts on stable backports, but if anyone has any better guidance LMK.
