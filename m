From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sun, 01 Sep 2019 16:59:33 +0000
Message-ID: <67827.rc319767594@nixpkgs.nixlore.dev>
In-Reply-To: <67827.patch.70e50d4a18eb@nixpkgs.nixlore.dev>
References: <67827@nixpkgs.nixlore.dev> <67827.patch.70e50d4a18eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827#discussion_r319767594
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/symbiyosys/default.nix b/pkgs/applications/science/logic/symbiyosys/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace $out/bin/sby \
>        --replace "##yosys-sys-path##" \
>                  "sys.path += [p + \"/share/yosys/python3/\" for p in [\"$out\", \"${yosys}\"]]"
> +    substituteInPlace $out/share/yosys/python3/sby_core.py \

Sigh. I'm thinking we should really just patch the SymbiYosys build system at this point to make these parameters optional or more robust for discovery. (We can work something out and submit a PR to Clifford later, though)
