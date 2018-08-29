From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:20:13 +0000
Message-ID: <45744.rc213696689@nixpkgs.nixlore.dev>
In-Reply-To: <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r213696689
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -144,6 +144,11 @@ exitHandler() {
>          # - system time for all child processes
>          echo "build time elapsed: " "${times[@]}"
>      fi
> +    if [ -n "${enablePhaseMetrics:-}" ] && [ -d "$out" ]; then

Maybe error out if enablePhaseMetrics is set but out is not a directory.
