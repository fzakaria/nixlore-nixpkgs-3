From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable nvidia-optical-flow-sdk when building opencv4 with cuda
Date: Fri, 20 Mar 2020 22:55:29 +0000
Message-ID: <81922.rc395923713@nixpkgs.nixlore.dev>
In-Reply-To: <81922.patch.dc1a15e7bd74@nixpkgs.nixlore.dev>
References: <81922@nixpkgs.nixlore.dev> <81922.patch.dc1a15e7bd74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81922#discussion_r395923713
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -166,6 +166,7 @@ stdenv.mkDerivation {
>    # Also, work around https://github.com/NixOS/nixpkgs/issues/26304 with
>    # what appears to be some stray headers in dnn/misc/tensorflow
>    # in contrib when generating the Python bindings:
> +  patches = lib.optionals enableCuda [ ./cuda_opt_flow.patch];

```suggestion
  patches = lib.optional ./cuda_opt_flow.patch;
```
