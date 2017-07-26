From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: do not import configuration from the base image
Date: Wed, 26 Jul 2017 09:57:49 +0000
Message-ID: <27634.rc129529808@nixpkgs.nixlore.dev>
In-Reply-To: <27634.patch.48c4c29cecde@nixpkgs.nixlore.dev>
References: <27634@nixpkgs.nixlore.dev> <27634.patch.48c4c29cecde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27634#discussion_r129529808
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

I think it should be enough to delete the `manifest.json`. Which is new since [docker/moby image spec v1.2](https://github.com/moby/moby/blob/master/image/spec/v1.2.md).
The problem is that the `manifest.json` describes which layers should be used and `buildImage` doesn’t create such a file.
So it definitely makes sense to not import the `manifest.json` from the base image 👍. I don’t think it is necessary to delete all json files.
