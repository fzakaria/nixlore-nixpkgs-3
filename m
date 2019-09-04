From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] FOSS FPGA toolchain: bump versions and enable tests
Date: Wed, 04 Sep 2019 16:02:02 +0000
Message-ID: <68107.rc320843636@nixpkgs.nixlore.dev>
In-Reply-To: <68107.patch.2f318882a6c8@nixpkgs.nixlore.dev>
References: <68107@nixpkgs.nixlore.dev> <68107.patch.2f318882a6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68107#discussion_r320843636
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -62,6 +64,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  doCheck = true;
> +  checkInputs = [ verilog ];
> +  checkTarget = "test";
> +  # checkPhase defaults to VERBOSE=y, which gets passed down to abc,
> +  # which then does $(VERBOSE)gcc, which then complains about not
> +  # being able to find ygcc. Life is pain.
> +  checkFlags = [ " " ];

lol
