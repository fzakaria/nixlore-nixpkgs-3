From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/wrappers: adopt, add more tests
Date: Sat, 02 Jan 2027 11:25:17 +0000
Message-ID: <605470.rc5122134516@nixpkgs.nixlore.dev>
In-Reply-To: <605470.patch.47144db14e4b@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev> <605470.patch.47144db14e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470#discussion_r5122134516
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wrappers.nix b/nixos/tests/wrappers.nix
> @@ -72,55 +143,88 @@ in
> [...]
> +      t.assertNotIn("OUTPUT_CHARSET", env)
> +      t.assertIn("HARMLESS", env)
> +
> +    with subtest("AT_SECURE auxval"):
> +      test_as_regular('${lib.getExe (get_at_secure pkgs)}', 'AT_SECURE=0')
> +      test_as_regular('/run/wrappers/bin/suid-get-at_secure', 'AT_SECURE=1')
> +      test_as_regular('/run/wrappers/bin/sgid-get-at_secure', 'AT_SECURE=1')
> +      test_as_regular('/run/wrappers/bin/cap-get-at_secure', 'AT_SECURE=0') # UH OH; reexec drops AT_SECURE while also propagating capabilities, this is potentially unsafe

@GrimmTheShrimp have you thought about setting `GLIBC_TUNABLES=glibc.rtld.enable_secure=1`? I think that could close this gap for glibc-linked binaries.
