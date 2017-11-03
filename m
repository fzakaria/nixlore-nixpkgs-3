From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-instrumentation: take DISPLAY from system-config
Date: Fri, 03 Nov 2017 19:01:46 +0000
Message-ID: <31198.rc148869192@nixpkgs.nixlore.dev>
In-Reply-To: <31198.patch.4531ec59551f@nixpkgs.nixlore.dev>
References: <31198@nixpkgs.nixlore.dev> <31198.patch.4531ec59551f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31198#discussion_r148869192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -28,7 +28,7 @@ let kernel = config.boot.kernelPackages.kernel; in
>            ''
>              export USER=root
>              export HOME=/root
> -            export DISPLAY=:0.0
> +            export DISPLAY=:${toString config.services.xserver.display}

This breaks the sddm test: `nixos/tests/sddm.nix`
