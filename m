From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 23:43:18 +0000
Message-ID: <39464.rc184236908@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184236908
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -200,15 +225,7 @@ rec {
>              "/bin/sh"
>            ];
>            __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
> -        } // lib.optionalAttrs (outputs' != [ "out" ]) {
> -          outputs = outputs';
> -        } // lib.optionalAttrs (attrs ? doCheck) {
> -          # TODO(@Ericson2314): Make unconditional / resolve #33599

I think you lost this TODO comment when moving this code upwards: I don't think with this PR #33599 would be solved yet? As it would require at least turning `config.doCheckByDefault` to default to `true`, which isn't coming until at least hydra has performed a world-rebuild with it and checked it failed no additional package, I guess.
