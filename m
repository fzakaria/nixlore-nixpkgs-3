From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 13:47:36 +0000
Message-ID: <21321.rc93439841@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93435542@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93435542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93439841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
> [...]
> +      substituteInPlace setup.py \
> +        --replace pypng>=0.0.18 purepng \
> +        --replace 'numpy>=1.9.2, <= 1.10.0.post2' 'numpy' \
> +        --replace 'argparse==1.2.1' 'argparse' \
> +        --replace 'protobuf==3.0.0a3' 'protobuf' \
> +    '';
> +      # --replace 'noise==1.2.2' 'noise' \
> +      # --replace 'PyPlatec==1.4.0' 'PyPlatec' \

No replace them as well. It's bad practice to pin exact versions, and its quite likely in the future these specific versions are not available.
