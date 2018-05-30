From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Wed, 30 May 2018 15:01:59 +0000
Message-ID: <41259.rc191803884@nixpkgs.nixlore.dev>
In-Reply-To: <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev> <41259.patch.82540b5e1a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#discussion_r191803884
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -12,20 +12,57 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-${version}-py3-none-any.whl";
> -    sha256 = "1mapv45n9wmgcq3i3im0pv0gmhwkxw5z69nsnxb1gfxbj1mz5h9m";
> -  };
> +  src = let dls = import ./tf1.7.1-hashes.nix;
> +    in
> +    fetchurl (

That's ugly. Maybe the following?
```nix
let
  version = python.majorVersion if stdenv.isDarwin else "${python.majorVersion}{python.minorVersion}";
  platform = "mac" if stdenv.isDarwin else "linux";
  unit = "gpu" if cudaSupport else "cpu";
  key = "${platform}_py_${version}_${unit}";
in dls.${key}
```

We don't support Python 3.4 and 3.5 so I think this should work.
