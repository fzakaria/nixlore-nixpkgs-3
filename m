From: "monacoremo" <monacoremo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Fri, 15 May 2020 21:14:50 +0000
Message-ID: <87879.rc426050291@nixpkgs.nixlore.dev>
In-Reply-To: <87879.rc425956197@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev> <87879.rc425956197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#discussion_r426050291
X-GitHub-Login: monacoremo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -34,9 +34,20 @@ let
>        substituteInPlace crypto/async/arch/async_posix.h \
>          --replace '!defined(__ANDROID__) && !defined(__OpenBSD__)' \
>                    '!defined(__ANDROID__) && !defined(__OpenBSD__) && 0'
> +    '' + optionalString (versionAtLeast version "1.1.1" && static)

It should probably also be good for 1.0.2. I'll test that and remove the check if it works!
