From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neovim-0.3.0 -> pythonPackages.pynvim-0.3.1
Date: Mon, 10 Dec 2018 07:38:48 +0000
Message-ID: <51758.rc240105959@nixpkgs.nixlore.dev>
In-Reply-To: <51758.patch.bc51418f1add@nixpkgs.nixlore.dev>
References: <51758@nixpkgs.nixlore.dev> <51758.patch.bc51418f1add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51758#discussion_r240105959
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neovim_gui/default.nix b/pkgs/development/python-modules/neovim_gui/default.nix
> @@ -20,9 +21,16 @@ buildPythonPackage rec {
> [...]
> -  patchPhase = ''
> +  patches = [
> +    (fetchpatch {
> +      url = https://github.com/neovim/python-gui/commit/48b714c96f0d0ea46921a1b670b2eec851e7af00.patch;
> +      sha256 = "1gia7ksyf8x7lkawrslq3ppv6k0hpp87q19g3hi28fl7lhh17kjn";
> +    })
> +  ];
> +

seems like your patch was accepted upstream. Can we bump the gui instead of patching it ?
