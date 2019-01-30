From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 30 Jan 2019 22:29:54 +0000
Message-ID: <49552.rc252464859@nixpkgs.nixlore.dev>
In-Reply-To: <49552.rc252410442@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev> <49552.rc252410442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#discussion_r252464859
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -574,7 +578,11 @@ _addToEnv() {
>                      ${pkgsHostTarget+"${pkgsHostTarget[@]}"} \
>                      ${pkgsTargetTarget+"${pkgsTargetTarget[@]}"}
>                  do
> +                    if [[ "$visitedPkgs" = *"$pkg"* ]]; then

Yeah I forgot to leave in the spaces here
