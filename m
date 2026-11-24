From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: enable structuredAttrs
Date: Tue, 24 Nov 2026 22:35:34 +0000
Message-ID: <592610.rc4687472796@nixpkgs.nixlore.dev>
In-Reply-To: <592610.patch.08536c343256@nixpkgs.nixlore.dev>
References: <592610@nixpkgs.nixlore.dev> <592610.patch.08536c343256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592610#discussion_r4687472796
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124223534.cdH4Ajaxdj71QdkZ8CK6wGQdPkhRIuhcKostzAauFtc@z>

> diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
> @@ -197,7 +197,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    '';
>  
>    postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
> -    makeFlagsArray+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
> +    makeFlags+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")

We probably should be able to move this into makeFlags directly (conditionally), but I'm not sure which build combination triggers the condition? `pkgsStatic.pkgsCross.something`?
