From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: improve support for crosscompiling to musl32
Date: Fri, 07 Jun 2019 19:44:16 +0000
Message-ID: <62817.rc291730150@nixpkgs.nixlore.dev>
In-Reply-To: <62817.rc291587721@nixpkgs.nixlore.dev>
References: <62817@nixpkgs.nixlore.dev> <62817.rc291587721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62817#discussion_r291730150
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -343,7 +343,9 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector pic"
>      '' + optionalString (targetPlatform.libc == "newlib") ''
>        hardening_unsupported_flags+=" stackprotector fortify pie pic"
> -    '' + optionalString targetPlatform.isNetBSD ''
> +      '' + optionalString (targetPlatform.libc == "musl" && targetPlatform.isi686) ''

I got the same issue on i486 and i586 as well. This should be ```targetPlatform.isx86_32``` to cover those cases.
