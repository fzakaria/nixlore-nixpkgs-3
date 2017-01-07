From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable fragile tests on darwin
Date: Sat, 07 Jan 2017 22:37:33 +0000
Message-ID: <21741.rc95067232@nixpkgs.nixlore.dev>
In-Reply-To: <21741.rc95065065@nixpkgs.nixlore.dev>
References: <21741@nixpkgs.nixlore.dev> <21741.rc95065065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21741#discussion_r95067232
X-GitHub-Login: acowley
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

So contrary to the original comment, you're suggesting we use a more fragile approach because it will fail noisily. That's certainly an advantage, at the expense of regular maintenance for a minor transient failure.

The comment about `substituteInPlace` being more common in `nixpkgs` is demonstrably false.
