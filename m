From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 16:37:50 +0000
Message-ID: <83241.rc399821922@nixpkgs.nixlore.dev>
In-Reply-To: <83241.rc399194585@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.rc399194585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r399821922
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -678,4 +678,36 @@ rec {
> [...]
> +       sanitizeDerivationName "../hello.bar # foo"
> +       => "-hello.bar-foo"
> +       sanitizeDerivationName ""
> +       => "unknown"
> +       sanitizeDerivationName pkgs.hello
> +       => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
> +  */
> +  sanitizeDerivationName = lib.flip lib.pipe [

It's less about reducing dependencies, but rather reducing mental overhead. By not using `flip` one doesn't need to know what `flip` does to understand this function.
