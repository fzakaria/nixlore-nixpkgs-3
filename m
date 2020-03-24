From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: Add `sanitizeDerivationName` function
Date: Tue, 24 Mar 2020 10:14:15 +0000
Message-ID: <83241.rc397039379@nixpkgs.nixlore.dev>
In-Reply-To: <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
References: <83241@nixpkgs.nixlore.dev> <83241.patch.4b206ac83ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83241#discussion_r397039379
X-GitHub-Login: Mic92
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

How much overhead do these compose function actually add?
