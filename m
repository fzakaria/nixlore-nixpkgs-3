From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch spotify from snapcraft
Date: Wed, 01 Aug 2018 15:04:05 +0000
Message-ID: <44123.rc206916377@nixpkgs.nixlore.dev>
In-Reply-To: <44123.patch.e875678f8ed3@nixpkgs.nixlore.dev>
References: <44123@nixpkgs.nixlore.dev> <44123.patch.e875678f8ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44123#discussion_r206916377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -63,7 +76,23 @@ stdenv.mkDerivation {
> [...]
> +      exit 1
> +    fi
> +    if ! grep -q '${version}' meta/snap.yaml; then
> +      echo "Package version differs from version found in snap metadata:"
> +      grep 'version: ' meta/snap.yaml
> +      echo "While the nix package specifies: ${version}."
> +      echo "You probably chose the wrong revision or forgot to update the nix version."
> +      #exit 1

Why is this commented out?
