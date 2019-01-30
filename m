From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 30 Jan 2019 19:43:39 +0000
Message-ID: <49552.rc252409730@nixpkgs.nixlore.dev>
In-Reply-To: <49552.patch.9172c1eee2e3@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev> <49552.patch.9172c1eee2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#discussion_r252409730
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -562,6 +562,10 @@ _addToEnv() {
>              (( "$depHostOffset" <= "$depTargetOffset" )) || continue
>              local hookRef="${hookVar}[$depTargetOffset - $depHostOffset]"
>              if [[ -z "${strictDeps-}" ]]; then
> +
> +                # Keep track of which packages we have visited before.
> +                local visitedPkgs=""

(I'm not an expert, but would it be better to use an array instead of building/scanning a string? IIRC there are some issues with some shell features so maybe it's a bad idea for those or other reasons)
