From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Fri, 10 May 2019 07:41:09 +0000
Message-ID: <61202.rc282777467@nixpkgs.nixlore.dev>
In-Reply-To: <61202.rc282665891@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev> <61202.rc282665891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#discussion_r282777467
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -37,6 +37,7 @@ in rec {
>      export CMAKE_OSX_ARCHITECTURES=x86_64
>      # Workaround for https://openradar.appspot.com/22671534 on 10.11.
>      export gl_cv_func_getcwd_abort_bug=no
> +    export LC_CTYPE=UTF-8

Yeah, I meant by having a C.UTF-8 locale generated on macOS instead of using `LC_CTYPE=UTF-8`.
