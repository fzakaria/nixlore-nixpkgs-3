From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Fri, 09 Feb 2018 16:20:43 +0000
Message-ID: <34420.rc167274933@nixpkgs.nixlore.dev>
In-Reply-To: <34420.patch.9635a4539113@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev> <34420.patch.9635a4539113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#discussion_r167274933
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -1,187 +1,112 @@
> [...]
> +  src = let dls = import ./tf1.4.1-hashes.nix;
> +    in
> +    fetchurl (
> +      if stdenv.isDarwin then
> +        if isPy3k then
> +          dls.mac_py_2_cpu
> +        else
> +          dls.mac_py_3_cpu

Seems to be a mixup here.
