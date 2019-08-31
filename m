From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 16:17:04 +0000
Message-ID: <67827.rc319729104@nixpkgs.nixlore.dev>
In-Reply-To: <67827.rc319729032@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.rc319729032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319729104
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
> @@ -8,14 +8,14 @@ with builtins;
>  
>  stdenv.mkDerivation rec {
>    pname = "yosys";
> -  version = "2019.08.21";
> +  version = "2019.08.31";

That doesn't include `-abc9`, and the QoS with plain `-abc` is laughably bad, at least on iCE40 and ECP5.
