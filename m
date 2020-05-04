From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 04 May 2020 07:10:59 +0000
Message-ID: <50679.rc419246706@nixpkgs.nixlore.dev>
In-Reply-To: <50679.rc238369951@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev> <50679.rc238369951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#discussion_r419246706
X-GitHub-Login: CMCDragonkai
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

I'm not sure what you mean here? Is there something you want to change here?
