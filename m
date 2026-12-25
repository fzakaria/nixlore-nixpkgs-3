From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:08:30 +0000
Message-ID: <601349.rc5056915856@nixpkgs.nixlore.dev>
In-Reply-To: <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5056915856
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200830.YnY2gD9AIr4miDSzi7n6e0prGBHw23QXFotOJcClRRg@z>

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  env.CARGO_TARGET_DIR = "./target";
> +
> +  preBuild = ''
> +    unset AWS_LC_SYS_USE_SYSTEM
> +  '';

can you use the system `aws-lc` like the secretspec package? I think dropping this block and adding `aws-lc` to `buildInputs` should do it.
