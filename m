From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: do not import configuration from the base image
Date: Wed, 26 Jul 2017 17:07:08 +0000
Message-ID: <27634.rc129635469@nixpkgs.nixlore.dev>
In-Reply-To: <27634.rc129529808@nixpkgs.nixlore.dev>
References: <27634@nixpkgs.nixlore.dev> <27634.rc129529808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27634#discussion_r129635469
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -434,6 +434,8 @@ rec {
>          if [[ -n "$fromImage" ]]; then
>            echo "Unpacking base image..."
>            tar -C image -xpf "$fromImage"
> +          # Do not import the base image configuration
> +          rm -f image/*.json

Yes, the `manifest.json` should be definitely deleted. The other file is the image config of the parent image, which could be (accordingly to the spec) optionally referenced in the `manifest.json`, but as `buildImage` doesn’t (yet) produce such a file it would be also ok the delete the config of the parent.
