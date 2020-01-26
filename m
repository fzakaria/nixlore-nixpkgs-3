From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Sun, 26 Jan 2020 04:30:05 +0000
Message-ID: <78501.rc370972846@nixpkgs.nixlore.dev>
In-Reply-To: <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r370972846
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/README.md b/pkgs/build-support/rust/README.md
> @@ -0,0 +1,39 @@
> [...]
> +   `cargoSha256`. We have a conditional flag to add the `Cargo.lock` into the
> +   vendor dir for inspection, but it defaults to false.
> +
> +3. We were previously vendoring into a directory, but would like to vendor into
> +   a compressed tar.gz file instead.
> +
> +
> +## Migration plan

I have updated the hash on every package that has `verifyCargoDeps = true;` in this PR, and verified that other rust packages with this set to false are not impacted, e.g., changing 1 character on the hash for `ripgrep` and re-building it produces an error that shows the old hash.  

I have a script to do the rest of them and set it to true everywhere, but figured I'd open the PR first for feedback about whether others agree this is a good idea in general first.  If so, once it's merged I can send the treewide follow-up PR that changes all the hashes and sets the attribute to true, then once that's merged I'll send another that removes the boolean.
