From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 02:54:12 +0000
Message-ID: <45744.rc222524509@nixpkgs.nixlore.dev>
In-Reply-To: <45744.rc213696689@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.rc213696689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r222524509
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -144,6 +144,11 @@ exitHandler() {
>          # - system time for all child processes
>          echo "build time elapsed: " "${times[@]}"
>      fi
> +    if [ -n "${enablePhaseMetrics:-}" ] && [ -d "$out" ]; then

my concern there was if I error out, then the actual error won't get displayed for why `$out` wasn't created.
