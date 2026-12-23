From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit / nix-prefetch-git: add support for sha256 Git repositories
Date: Wed, 23 Dec 2026 09:05:51 +0000
Message-ID: <584087.c7986578356@nixpkgs.nixlore.dev>
In-Reply-To: <584087@nixpkgs.nixlore.dev>
References: <584087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584087#issuecomment-7986578356
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223090551.8xGlcKAqciYgBYiS3ecXqIBRnhF8d4L1fedXgFpn6SE@z>

1. Object hash algorithm detection:
   - We should first investigate the current precedence for `nix-prefetch-git` to consider a given `--rev` string as a reference or a (potentially truncated) revision hash, and also the possibility for 40-hex to be a truncated sha256.
   - `nix-prefetch-git` could accept an option that specify the object format.
     When `fetchgit` (which never supports revision abbreviation) takes the `rev = <full-length revision>` argument, it should invoke `nix-prefetch-git` with the revision algorithm specified explicitly.
   - As for tags and other references, I prefer detecting the remote `objectFormat`.
   - We could also consider the situation where the upstream performs an in-place `objectFormat` change. Such change may change the FOD hash for FODs using `leaveDotGit = true` or running Git commands with `postFetch` or `postCheckout`. That said, such a scenario would be rare, and the responsibility should not be on the Nixpkgs side. (GitHub just added their sha256 support preview three weeks ago on 2026-12−03, and it currently don't allow in-place `objectFormat` transition.
2. Let's make `make_deterministic_repo` fail on SHA-256 repos with an error message suggesting the user to consider `leaveDotGit = false`, unless some package proves to rely on `leaveDotGit = true` and alternative implementations are not practical.
3. Sounds great!
