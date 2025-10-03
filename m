From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Fri, 03 Oct 2025 09:07:11 +0000
Message-ID: <371092.rc2401301529@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.1eebdbcdfd5d@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.1eebdbcdfd5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2401301529
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251003090711.V67GP3DpSOfs8X3YEcq6cwuwMHvEK2JPUftzsIFpGQM@z>

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -97,11 +97,20 @@ lib.warnIf (withDocs != null)
> [...]
>        "bash_cv_getenv_redef=${
> -        if !(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD)) then "yes" else "no"
> +        if !(with stdenv.hostPlatform; isStatic && (isOpenBSD || isFreeBSD || isMlibc)) then "yes" else "no"
>        }"
>      ]
> +    ++
> +      lib.optionals
> +        (stdenv.hostPlatform != stdenv.buildPlatform && (with stdenv.hostPlatform; isStatic && isMlibc))

If mlibc is expected to always have strchrnul, let's just set this for all mlibc builds.
