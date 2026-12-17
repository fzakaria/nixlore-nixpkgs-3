From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: miscellaneous tidying
Date: Thu, 17 Dec 2026 07:57:07 +0000
Message-ID: <595660.rc4958937593@nixpkgs.nixlore.dev>
In-Reply-To: <595660.patch.769c882eec85@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.patch.769c882eec85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4958937593
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217075707.8GvUInos_9SP_OlMo-92xBfmkI1o5p307D8dSDVOZo0@z>

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -316,6 +316,15 @@ make_deterministic_repo(){
> [...]
>      (
>      cd "$repo"
> +
> +    # Detect and fail if the repo uses reftables, as this function doesn't
> +    # (yet) make those deterministic.
> +    if [[ -e .git/reftable ]]; then
> +        echo 'cannot make a reftable-based Git repository deterministic' >&2
> +        echo 'consider setting `GIT_DEFAULT_REF_FORMAT=files` in your derivation environment' >&2

Should we suggest `fetchgit` users to use `leaveDotGit = false;` here?

```suggestion
        echo 'cannot make a reftable-based Git repository deterministic' >&2
        echo 'consider setting `GIT_DEFAULT_REF_FORMAT=files` in your derivation environment' >&2
        echo 'or instruct `fetchgit` or `nix-prefetch-git` not to preserve .git' >&2
```
