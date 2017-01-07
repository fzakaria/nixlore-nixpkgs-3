From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable fragile tests on darwin
Date: Sat, 07 Jan 2017 21:31:25 +0000
Message-ID: <21741.rc95066184@nixpkgs.nixlore.dev>
In-Reply-To: <21741.rc95065065@nixpkgs.nixlore.dev>
References: <21741@nixpkgs.nixlore.dev> <21741.rc95065065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21741#discussion_r95066184
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -110,8 +110,13 @@ stdenv.mkDerivation {
>    # back to darwin 10.4. This causes the OS name to be recorded as
>    # "10.4" rather than the expected "osx". But mk/rt.mk expects the
>    # built library name to have an "_osx" suffix on darwin.
> +  # The `timeouts` and `ttl` tests in the tcp module are fragile and
> +  # tend to fail on hydra, so we take off the `test` attribute.
>    optionalString stdenv.isDarwin ''
>      substituteInPlace mk/rt.mk --replace "_osx" "_10.4"
> +    sed -z -e 's/#\[test\]\n[[:space:]]*fn timeouts()/#[cfg_attr(target_os = "macos", ignore)]\n    #[test]\n    fn timeouts()/' \

The problem is that it will silently break as soon as the `sed` doesn't match anymore. At least with a `.patch` we will get a build error instead of sporadic failures because it doesn't apply cleanly anymore. Also note that there are already other tests we disable via this mechanism.

If you really don't want to create a patchfile, please use `substituteInPlace` instead of `sed` as it's more readable (as suggested in https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) and more commonly used in nixpkgs.

Also, there's no need to use the `cfg_attr(target_os)="macos"` as `sed` is only called for darwin anyway. Just disabling the test completely instead of conditionally should simplify the line even more.
