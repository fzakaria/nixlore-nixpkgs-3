From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] FOSS FPGA toolchain: bump versions and enable tests
Date: Thu, 05 Sep 2019 03:23:43 +0000
Message-ID: <68107.rc321060179@nixpkgs.nixlore.dev>
In-Reply-To: <68107.patch.2f318882a6c8@nixpkgs.nixlore.dev>
References: <68107@nixpkgs.nixlore.dev> <68107.patch.2f318882a6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68107#discussion_r321060179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -62,6 +64,14 @@ stdenv.mkDerivation rec {
>      (cd misc && ${protobuf}/bin/protoc --cpp_out ../backends/protobuf/ ./yosys.proto)
>    '';
>  
> +  doCheck = true;
> +  checkInputs = [ verilog ];
> +  checkTarget = "test";

this should be the default
```suggestion
```
