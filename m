From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eigen_5: enable strictDeps, structuredAttrs, clean doc; eigen{,_5}: add *ConfigModules and tests
Date: Tue, 29 Dec 2026 16:35:43 +0000
Message-ID: <608758.rc5088366229@nixpkgs.nixlore.dev>
In-Reply-To: <608758.rc5085018576@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev> <608758.rc5085018576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758#discussion_r5088366229
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
> @@ -58,10 +63,27 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake --build . -t install-doc
>    '';
>  
> +  preFixup = lib.optionalString withDoc ''
> +    # Remove ~100MB worth of junk
> +    rm -rf $doc/share/doc/Eigen3/{examples,snippets,special_examples,}/CMakeFiles

The `.tgz` file: sure.

I'm not sure if it's a good idea to remove the executables: the examples / snippets are set up to have source code + executable + expected output together. If you remove the executables you might as well remove the examples/snippets entirely, and if you do that it's probably a good idea to see if those can't be patched out of the CMake entirely to avoid the build time.
