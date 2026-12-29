From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eigen_5: enable strictDeps, structuredAttrs, clean doc; eigen{,_5}: add *ConfigModules and tests
Date: Tue, 29 Dec 2026 11:07:27 +0000
Message-ID: <608758.rc5085018576@nixpkgs.nixlore.dev>
In-Reply-To: <608758.patch.4ce3f59eec2a@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev> <608758.patch.4ce3f59eec2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758#discussion_r5085018576
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229110727.PVP9EFadYaf06NqRGVCOmf11qBSYpnAkgMMKMx4j3zM@z>

> diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
> @@ -58,10 +63,27 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake --build . -t install-doc
>    '';
>  
> +  preFixup = lib.optionalString withDoc ''
> +    # Remove ~100MB worth of junk
> +    rm -rf $doc/share/doc/Eigen3/{examples,snippets,special_examples,}/CMakeFiles

wow, thanks for finding this.

There is also 22MB of html/eigen-doc.tgz which can be removed, and a 44MB of executables (`find . -type f -executable`). Can we remove that too ?
