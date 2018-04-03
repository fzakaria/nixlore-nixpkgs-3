From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Tue, 03 Apr 2018 09:16:43 +0000
Message-ID: <38371.rc178760359@nixpkgs.nixlore.dev>
In-Reply-To: <38371.patch.fe2fea65c5cc@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev> <38371.patch.fe2fea65c5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#discussion_r178760359
X-GitHub-Login: Profpatsch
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

Does this mean we can’t fetch specific tags with this new implementation? Or does it mean you have to fetch the digest first and use that? What happens if the tag is set but the digest isn’t?
