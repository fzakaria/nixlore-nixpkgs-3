From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 21:04:47 +0000
Message-ID: <72038.rc339315841@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339315841
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage {
> +  pname   = "minc2-simple";
> +  version = minc2_simple.version;
> +
> +  src = minc2_simple.src;
> +
> +  checkInputs = [ pytest minc_tools mni_autoreg ];
> +  buildInputs = [ cffi six numpy scipy hdf5 libminc minc2_simple ];

i would also switch the order of build and checkInputs, as buildPhase comes before check :)
