From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Sun, 05 Aug 2018 06:47:52 +0000
Message-ID: <17886.rc207726995@nixpkgs.nixlore.dev>
In-Reply-To: <17886.patch.e62f88b65774@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev> <17886.patch.e62f88b65774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#discussion_r207726995
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -236,6 +243,11 @@ rec {
>            ];
>            __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
>          };
> +      # TODO: use dependencies/propagatedDependencies instead of just nativeBuildInputs?

@Ericson2314, any help you could provide here as to the correct incantation/set of dependencies to use here would be appreciated. I used `nativeBuildInputs` to prototype this as `cmake` is always in `nativeBuildInputs`, at least AFAIK.
