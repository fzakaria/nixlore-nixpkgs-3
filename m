From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 3.1.1 -> 4.0.3
Date: Sun, 18 Feb 2018 19:53:05 +0000
Message-ID: <34893.rc168963209@nixpkgs.nixlore.dev>
In-Reply-To: <34893.patch.c275c3dc3039@nixpkgs.nixlore.dev>
References: <34893@nixpkgs.nixlore.dev> <34893.patch.c275c3dc3039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34893#discussion_r168963209
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -216,6 +220,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +    # TODO eliminate use of env.
> +    find -type f -print0 | xargs -0 sed -i \
> +      -e 's|/usr/bin/env|${coreutils}/bin/env|g' \
> +      -e 's|/usr/bin/make|${gnumake}/bin/make|g' \
> +      -e 's|/bin/mkdir|${coreutils}/bin/mkdir|g' \
> +      -e 's|/bin/cp|${coreutils}/bin/cp|g' \
> +      -e 's|/usr/bin/file|${file}/bin/file|g'

Bit heavy-handed, but if it does the trick... works for me!
