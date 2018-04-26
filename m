From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 12:30:36 +0000
Message-ID: <39464.rc184370601@nixpkgs.nixlore.dev>
In-Reply-To: <39464.rc184236908@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.rc184236908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184370601
X-GitHub-Login: oxij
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

Fair enough. Will fix.
