From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: add flags for efficent math on CPU
Date: Wed, 25 Oct 2017 20:10:16 +0000
Message-ID: <30786.rc146972545@nixpkgs.nixlore.dev>
In-Reply-To: <30786.patch.824cfbb0a27c@nixpkgs.nixlore.dev>
References: <30786@nixpkgs.nixlore.dev> <30786.patch.824cfbb0a27c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30786#discussion_r146972545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -7,6 +7,9 @@
>  , cudaSupport ? false, nvidia_x11 ? null, cudatoolkit ? null, cudnn ? null
>  # Default from ./configure script
>  , cudaCapabilities ? [ "3.5" "5.2" ]
> +, sse42Support ? false
> +, avx2Support ? false
> +, fmaSupport ? false

What happens if this is enabled, but not supported by the hardware? Would it still works?
