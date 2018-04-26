From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 17:50:25 +0000
Message-ID: <39464.rc184477302@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184477302
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -127,14 +127,10 @@ rec {
> [...]
> -                 then doCheck
> -                 else attrs.crossAttrs.doCheck or false;
> -
> -      doInstallCheck' = if stdenv.hostPlatform == stdenv.buildPlatform
> -                        then doInstallCheck
> -                        else attrs.crossAttrs.doInstallCheck or false;
> +      # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
> +      # no package has `doCheck = true`.

"no package has `doCheck = true`." is an excellent way to phrase it, thanks :).
