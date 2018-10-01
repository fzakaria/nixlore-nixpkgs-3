From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost fiber fix #47537
Date: Mon, 01 Oct 2018 20:12:22 +0000
Message-ID: <47540.rc221740885@nixpkgs.nixlore.dev>
In-Reply-To: <47540.patch.fb5ff8c270d0@nixpkgs.nixlore.dev>
References: <47540@nixpkgs.nixlore.dev> <47540.patch.fb5ff8c270d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47540#discussion_r221740885
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -171,7 +171,7 @@ stdenv.mkDerivation {
>    postFixup = ''
>      # Make boost header paths relative so that they are not runtime dependencies
>      cd "$dev" && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
> -      -exec sed '1i#line 1 "{}"' -i '{}' \;
> +      -exec sed 's/^\xef\xbb\xbf//;1i#line 1 "{}"' -i '{}' \;

Nitpick just to be safe: can you please change this into `1s/^\xef\xbb\xbf//;` to make sure it only applies to line 1, as the BOM can only be in line 1.
