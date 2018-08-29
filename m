From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:22:20 +0000
Message-ID: <45744.rc213697635@nixpkgs.nixlore.dev>
In-Reply-To: <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r213697635
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1280,6 +1299,11 @@ genericBuild() {
>          if [ "$curPhase" = unpackPhase ]; then
>              cd "${sourceRoot:-.}"
>          fi
> +        phase_end_time=$(date '+%s')
> +        duration=$((phase_end_time - phase_start_time))
> +        if [ -n "${enablePhaseMetrics:-}" ]; then
> +            echo "time.$curPhase $duration" >> "$NIX_BUILD_TOP/metrics"

Maybe set it to `time.$curPhase.user` or whichever of user/system/real is wall clock time, to be consistent with the other metrics emitted.
