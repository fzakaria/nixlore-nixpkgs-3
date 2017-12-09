From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sat, 09 Dec 2017 09:00:06 +0000
Message-ID: <32438.rc155916957@nixpkgs.nixlore.dev>
In-Reply-To: <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev> <32438.patch.f1e165594363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#discussion_r155916957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -1,38 +1,52 @@
> [...]
> +    fetchSubmodules = true;
> +    sha256 = "0zbndardq3fpvxfa9qamkms0x7kxla4657lccrpyymydn97n888a";
>    };
>  
> -  checkPhase = ''
> -    ${stdenv.shell} test/run_test.sh
> -  '';
> +  preConfigure = if cudnn != null then

lib.optionalString
