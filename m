From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 02:58:17 +0000
Message-ID: <45744.rc222524957@nixpkgs.nixlore.dev>
In-Reply-To: <45744.rc213697635@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.rc213697635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r222524957
X-GitHub-Login: disassembler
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

I wanted it to be unique since both would show up in the metrics file, it might get confusing which one is the duration between two timestamps and which one is the performance metric `real` coming from the more detailed function.
