From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Thu, 04 Oct 2018 02:56:22 +0000
Message-ID: <45744.rc222524748@nixpkgs.nixlore.dev>
In-Reply-To: <45744.rc213711045@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev> <45744.rc213711045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#discussion_r222524748
X-GitHub-Login: disassembler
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

This was about collecting the real/user/system times. It's possible the times command might work. I need to play around with it some.
