From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Sun, 29 Mar 2020 16:37:02 +0000
Message-ID: <83241.rc399821828@nixpkgs.nixlore.dev>
In-Reply-To: <83241.rc397039379@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.rc397039379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r399821828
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

Shouldn't be too much. Though I have a change to it here which would improve performance a bit: https://github.com/NixOS/nixpkgs/pull/78640/commits/8022565db4a7f983ad9918990f9bd2e4a2a4a453
