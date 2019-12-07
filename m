From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Sat, 07 Dec 2019 16:16:50 +0000
Message-ID: <75117.rc355129995@nixpkgs.nixlore.dev>
In-Reply-To: <75117.rc355061607@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev> <75117.rc355061607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#discussion_r355129995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phoronix-test-suite/tests.nix b/pkgs/tools/misc/phoronix-test-suite/tests.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, phoronix-test-suite }:
> +
> +with phoronix-test-suite;
> +
> +stdenv.mkDerivation {

I think `meta.timeout` only works on Hydra. And `runCommand` is just a wrapper over `stdenv.mkDerivation` https://github.com/NixOS/nixpkgs/blob/61f135cef67d4db42bc64c748aca1016424fa763/pkgs/build-support/trivial-builders.nix#L6
