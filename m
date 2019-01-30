From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 30 Jan 2019 22:29:33 +0000
Message-ID: <49552.rc252464747@nixpkgs.nixlore.dev>
In-Reply-To: <49552.rc252409730@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev> <49552.rc252409730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#discussion_r252464747
X-GitHub-Login: matthewbauer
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

Yeah that might have been a better idea… I am kind of wanting to just fix the argmax issue as it seems to still be happening. Making this more performant would definitely be better.
