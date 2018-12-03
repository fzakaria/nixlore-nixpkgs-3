From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 03 Dec 2018 17:46:12 +0000
Message-ID: <50679.rc238369951@nixpkgs.nixlore.dev>
In-Reply-To: <50679.patch.21a10f97e0cd@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev> <50679.patch.21a10f97e0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#discussion_r238369951
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/weights/keras/common.nix b/pkgs/applications/science/machine-learning/weights/keras/common.nix
> @@ -0,0 +1,21 @@
> +{ stdenvNoCC, fetchurl, model, version, weights, sha256 }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  inherit version;
> +  name = "${model}-${version}";
> +  src = fetchurl {
> +    inherit sha256;
> +    url = "https://github.com/keras-team/keras-applications/releases/download/${model}/${weights}";

The upstream tag is just `resnet` apparently so if your `${model}` is `resnet50` you will fail to fetch anything.
Moreover, I don't what upstream intend to do in the future but if they keep the same tag for future data updates then it means this URL is not stable. :/ (i.e. they may not use another tag for newer releases)
