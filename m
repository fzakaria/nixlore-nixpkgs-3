From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Sun, 06 Oct 2019 06:18:42 +0000
Message-ID: <70368.rc331772810@nixpkgs.nixlore.dev>
In-Reply-To: <70368.patch.78f241d4be54@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev> <70368.patch.78f241d4be54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#discussion_r331772810
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -96,6 +96,12 @@ stdenv.mkDerivation rec {
>      # Disable cgo lookup tests not works, they depend on resolver
>      rm src/net/cgo_unix_test.go
>  
> +    # Disable TestGcSys because it's flakey in our tests, but the failure is not
> +    # reproducible by multiple people in other environments.
> +    # See https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-537849272 and following
> +    # NOTE: Try re-enabling for releases newer than 1.12.9
> +    sed -i '/TestGcSys/areturn' src/runtime/gc_test.go

Can this be done on the affected Arch only? I believe `i686` is the culprit.
