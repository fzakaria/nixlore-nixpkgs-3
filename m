From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: avoid running the same hook twice
Date: Wed, 30 Jan 2019 19:45:25 +0000
Message-ID: <49552.rc252410442@nixpkgs.nixlore.dev>
In-Reply-To: <49552.patch.9172c1eee2e3@nixpkgs.nixlore.dev>
References: <49552@nixpkgs.nixlore.dev> <49552.patch.9172c1eee2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49552#discussion_r252410442
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -574,7 +578,11 @@ _addToEnv() {
>                      ${pkgsHostTarget+"${pkgsHostTarget[@]}"} \
>                      ${pkgsTargetTarget+"${pkgsTargetTarget[@]}"}
>                  do
> +                    if [[ "$visitedPkgs" = *"$pkg"* ]]; then

Is this susceptible to false matches when package is a substring of another?

Oh, nevermind, these are probably store paths so that can't happen, right? :)
