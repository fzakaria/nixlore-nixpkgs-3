From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 16:55:53 +0000
Message-ID: <33480.rc160054538@nixpkgs.nixlore.dev>
In-Reply-To: <33480.rc160041893@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.rc160041893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160054538
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -17,7 +17,7 @@ let
>      hardeningEnable = [ "pie" ];
>      installPhase = ''
>        mkdir -p $out/bin
> -      gcc -Wall -O2 -DWRAPPER_DIR=\"${parentWrapperDir}\" \
> +      ${pkgs.stdenv.cc.targetPrefix}cc -Wall -O2 -DWRAPPER_DIR=\"${parentWrapperDir}\" \

Ahh, fair point.
