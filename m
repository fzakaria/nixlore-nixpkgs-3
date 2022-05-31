From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 31 May 2022 14:12:13 +0000
Message-ID: <78640.rc885692787@nixpkgs.nixlore.dev>
In-Reply-To: <78640.patch.30ad4eea5bff@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.patch.30ad4eea5bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r885692787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -678,4 +678,36 @@ rec {
> [...]
> +       validDerivationName "../hello.bar # foo"
> +       => "-hello.bar-foo"
> +       validDerivationName ""
> +       => "unknown"
> +       validDerivationName pkgs.hello
> +       => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
> +  */
> +  validDerivationName = lib.flip lib.pipe [

Seems like this was a precursor to `sanitizeDerivationName` :)

Times have changed!

```
nix-repl> stdenv.mkDerivation { name = "hi!@#$%^&*()"; }
«derivation /nix/store/180bgrm5h84yc9vcg8fpp9p7jks1n9yj-hi-.drv»

```
