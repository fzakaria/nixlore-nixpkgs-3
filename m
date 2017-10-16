From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Mon, 16 Oct 2017 21:47:58 +0000
Message-ID: <30484.rc144978040@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r144978040
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -97,6 +97,11 @@ stdenv.mkDerivation {
>    outputs = [ "out" "man" ];
>  
>    passthru = {
> +    # "cc" is the generic name for a C compiler, but there is no one for package
> +    # providing the linker and related tools. The two we use now are GNU
> +    # Binutils, and Apple's "cctools"; "binutils" as an attempt to find an
> +    # unused middle-ground name that evokes both.
> +    bintools = binutils_bin;

@copumpkin I ended up going with "bintools" rather than "utils", for the reasons above, but the concept is the same as what I mentioned in https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-333688023 .
