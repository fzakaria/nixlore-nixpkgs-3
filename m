From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 29 Aug 2018 14:53:15 +0000
Message-ID: <45744.rc213711045@nixpkgs.nixlore.dev>
In-Reply-To: <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.patch.c14f5dd48422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r213711045
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1012,7 +1030,7 @@ buildPhase() {
>          )
>  
>          echoCmd 'build flags' "${flagsArray[@]}"
> -        make ${makefile:+-f $makefile} "${flagsArray[@]}"
> +        performance-metrics "build" make ${makefile:+-f $makefile} "${flagsArray[@]}"

Is this and the other calls to `performance-metrics` actually needed given that the duration of the phase is already tracked? The overhead of the phase is probably neglible.
