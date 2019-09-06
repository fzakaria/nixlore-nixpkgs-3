From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bayescan: init at 2.1
Date: Fri, 06 Sep 2019 18:35:27 +0000
Message-ID: <68191.rc321860645@nixpkgs.nixlore.dev>
In-Reply-To: <68191.patch.41011fb49961@nixpkgs.nixlore.dev>
References: <68191@nixpkgs.nixlore.dev> <68191.patch.41011fb49961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68191#discussion_r321860645
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bayescan/default.nix b/pkgs/applications/science/biology/bayescan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ unzip ];
> +
> +  # Disable FORTIFY_SOURCE or the binary fails with "buffer overflow"
> +  hardeningDisable = [ "fortify" ];
> +
> +  sourceRoot = "BayeScan${version}/source";
> +
> +  preBuild = ''

We tend to do such things as `postPatch` rather than `preBuild` :man_shrugging:
