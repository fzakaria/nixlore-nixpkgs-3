From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Sun, 06 Oct 2019 07:24:11 +0000
Message-ID: <70368.rc331774831@nixpkgs.nixlore.dev>
In-Reply-To: <70368.rc331772810@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev> <70368.rc331772810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#discussion_r331774831
X-GitHub-Login: d-goldin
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

@kalbasit: I was considering this too initially, but then thought that since we've seen this failure on x86_64 too when run on ofborg might as well just get this out of the way for the release and keep the test in on master and everywhere else to see if this stops happening with some newer version of GO. We saw such a failure when trying the upstream patch: https://github.com/NixOS/nixpkgs/pull/69359/checks?check_run_id=234367395 .
