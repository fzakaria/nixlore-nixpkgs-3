From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Thu, 22 Jun 2017 19:46:31 +0000
Message-ID: <26772.rc123605305@nixpkgs.nixlore.dev>
In-Reply-To: <26772.patch.c3da83cd4017@nixpkgs.nixlore.dev>
References: <26772@nixpkgs.nixlore.dev> <26772.patch.c3da83cd4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772#discussion_r123605305
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/3.16.14.nix b/pkgs/development/libraries/v8/3.16.14.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>      export PATH=$TMPDIR:$PATH
>    '' + ''
>      PYTHONPATH="tools/generate_shim_headers:$PYTHONPATH" \
> +    GYP_DEFINES="mac_deployment_target=$MACOSX_DEPLOYMENT_TARGET" \

hmm, clearly this should be darwin only, let me see...
