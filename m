From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added bionic dynamic linker
Date: Wed, 28 Mar 2018 01:29:57 +0000
Message-ID: <37957.rc177618061@nixpkgs.nixlore.dev>
In-Reply-To: <37957.patch.d390ee74e325@nixpkgs.nixlore.dev>
References: <37957@nixpkgs.nixlore.dev> <37957.patch.d390ee74e325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37957#discussion_r177618061
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -53,6 +53,7 @@ let
>    dynamicLinker =
>      /**/ if libc == null then null
>      else if targetPlatform.libc == "musl"             then "${libc_lib}/lib/ld-musl-*"
> +    else if targetPlatform.libc == "bionic"           then "/system/bin/linker"

If/when we get bionic built from source, we can make that further conditional
