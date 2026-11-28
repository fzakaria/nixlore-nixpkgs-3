From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lean4: bundle external kernels
Date: Sat, 28 Nov 2026 18:13:06 +0000
Message-ID: <591796.rc4728255031@nixpkgs.nixlore.dev>
In-Reply-To: <591796.rc4720746223@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.rc4720746223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4728255031
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128181306.dHOPJ_GLCtqfdV9Pb9nvN8lB82JpO89KBQP0CvnnF0E@z>

> diff --git a/pkgs/by-name/le/lean4lean/package.nix b/pkgs/by-name/le/lean4lean/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  isLibrary = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "digama0";
> +    repo = "lean4lean";
> +    rev = "23fd0341e823a332ce5df21a1897c8afcbf34471";
> +    hash = "sha256-uxhqjvkFDP+LCtczFqiiTqFQPfA1Q+V/O6p6xr3F2QI=";

> Might need to be patched, see [here](https://github.com/stephen-huan/nixpkgs/blob/782eb94f144c13cefe9860258f9ca38ceeaf952f/pkgs/by-name/le/lean4lean/0001-fix-fix-build.patch).

So as it turns out using Kha's fork is advisable for the time being. digama0's master does not understand the `--import` CLI flag used by `lake check --paranoid`: https://github.com/digama0/lean4lean/compare/master...Kha:lean4-bundle-4.35

(I did not actually test `lake check --paranoid` with digama0/master ^^')

I've added a test under `lean4.passthru.tests.checktest` that exercises `lake check --paranoid` and `lake comparator --paranoid` too.
