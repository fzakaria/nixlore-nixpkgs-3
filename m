From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sat, 28 Mar 2020 11:48:50 +0000
Message-ID: <83241.rc399653347@nixpkgs.nixlore.dev>
In-Reply-To: <83241.rc399194585@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.rc399194585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r399653347
X-GitHub-Login: rpearce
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

(noob question about how this works!)

Does this remove the dependency on `lib.flip` by explicitly accepting the `string` as an argument before passing it on to `pipe`'s first argument? In essence, this sacrifices the point-free solution for 1 less dependency?
