From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tuptime: Init Package, Module and Test
Date: Thu, 02 Apr 2020 16:53:34 +0000
Message-ID: <83301.rc402463325@nixpkgs.nixlore.dev>
In-Reply-To: <83301.patch.ef65b728d303@nixpkgs.nixlore.dev>
References: <83301@nixpkgs.nixlore.dev> <83301.patch.ef65b728d303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83301#discussion_r402463325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tuptime/default.nix b/pkgs/tools/system/tuptime/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "0p5v1jp6bl0hjv04q3gh11q6dx9z0x61h6svcbvwp5ni0h1bkz1a";
> +  };
> +
> +  buildInputs = [ python3 ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"

you can remove these and below doublequotes - nix store paths don't contain spaces.
