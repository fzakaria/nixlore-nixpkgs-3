From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 06 Nov 2019 21:15:27 +0000
Message-ID: <61253.rc343331114@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r343331114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    sha256 = "0n9k24ipgivvvd42h2bn26n4yjab0103ikjwhgcg668vbd5mv587";
> + };
> +  resnet101 = fetchzip {
> +    url = "http://download.tensorflow.org/models/resnet_v1_101_2016_08_28.tar.gz";
> +    sha256 = "0h7b963px3xma936zysj54c8l930h3jyss7jv0gzbxalvxzq459x";
> + };
> +
> +  nativeBuildInputs = [ setuptools_scm curl gzip gnutar];

What do you need `curl` for? This won't be able to download anything from the internet in our sandboxes, the only exception is fixed-output derivations.
