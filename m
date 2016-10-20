From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tensorflowcudnn
Date: Thu, 20 Oct 2016 14:28:44 +0000
Message-ID: <19701.rc84294745@nixpkgs.nixlore.dev>
In-Reply-To: <19701.patch.e407b9f01826@nixpkgs.nixlore.dev>
References: <19701@nixpkgs.nixlore.dev> <19701.patch.e407b9f01826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19701#discussion_r84294745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30090,6 +30090,41 @@ in modules // {
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "https://storage.googleapis.com/tensorflow/linux/gpu/tensorflow-${version}-cp27-none-linux_x86_64.whl";
> +      sha256 = "1r8zlz95sw7bnjzg5zdbpa9dj8wmp8cvvgyl9sv3amsscagnnfj5";
> +    };
> +
> +    buildInputs = with self; [ pkgs.swig ];
> +    propagatedBuildInputs = with self; [ numpy six protobuf3_0 pkgs.cudatoolkit75 pkgs.cudnn5_cudatoolkit75 pkgs.gcc49 self.mock ];

`mock` is a `propagatedBuildInput`? That's odd.
