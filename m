From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Mon, 14 Dec 2026 18:28:56 +0000
Message-ID: <602133.rc4918129856@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.e48176d9fd66@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.e48176d9fd66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4918129856
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214182856.xYqd0kv6OOcxrfztF_abrkhFbUF6HYcV0EhyshAA53g@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,46 @@ let
>        platform,
>        extraMakeFlags ? [ ],
>        extraMeta ? { },
> +      extraNativeBuildInputs ? [ ],

hm, this is easy to get wrong for an end user, for example when providing a non-empty value for this argument by a user outside of this `callPackage`, the values won't get spliced properly, thus requiring using stuff like `pkgsBuildBuild`. I see we're only using it to add cmake for that one package, is there a reason we shouldn't just always include that in `nativeBuildInputs`?
