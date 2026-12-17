From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Thu, 17 Dec 2026 23:27:58 +0000
Message-ID: <595660.rc4970699963@nixpkgs.nixlore.dev>
In-Reply-To: <595660.rc4958937593@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev> <595660.rc4958937593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#discussion_r4970699963
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217232758.5RCK4SFgEQGFAT3sHunIvahOk7VmKCM4-6VOkZctUAg@z>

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

Good suggestion!
