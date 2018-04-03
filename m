From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Tue, 03 Apr 2018 14:27:46 +0000
Message-ID: <38371.rc178843099@nixpkgs.nixlore.dev>
In-Reply-To: <38371.rc178760359@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev> <38371.rc178760359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#discussion_r178843099
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -32,7 +32,33 @@ rec {
> [...]
> +      # To find the digest of an image, you can use skopeo:
> +      # skopeo inspect docker://docker.io/nixos/nix:1.11 | jq -r '.Digest'
> +      # sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b
> +      imageDigest ? "",
> +      # If the image digest is specified, the tag is only used at
> +      # Docker image loading (to set a tag), ie. it is not used to
> +      # pull the image (both digest and tag are not supported by
> +      # Skopeo yet).

The tag is only ignored to pull the image if a specified image digest doesn't match to the specified image tag. In this case, we could ensure the digest matches the expected tag by using `skopeo inspect` before pulling the image.

I would like to avoid to have to encode the attribute type (digest or tag) in the reference string. For the user, it is more convenient to just have to set an attribute named `digest` or `tag` instead of having to put a `:` or a `@` in the image reference string. 
Moreover, the tag is always required (even if digest is specified) to create the image.

Another way would be to create a `pullImage` that only use digest and a `pullImageByTag` function that could take different type of arguments.
I'm not sure if we have to let - forever - the user pull images with a tag since they are not immutable.
