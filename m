From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Sun, 06 Dec 2020 22:02:47 +0000
Message-ID: <82729.rc537133514@nixpkgs.nixlore.dev>
In-Reply-To: <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev> <82729.patch.a6fb16903b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#discussion_r537133514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -221,7 +240,10 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-fno-common";
> +  NIX_CFLAGS_COMPILE =
> +    optionals stdenv.isDarwin ["-fno-common"]
> +    ++ [ "-UPIPE_SEARCH_DIR"
> +         "-DPIPE_SEARCH_DIR=\"${placeholder "drivers"}/lib/gallium-pipe\"" ];

```suggestion
  NIX_CFLAGS_COMPILE = optionals stdenv.isDarwin ["-fno-common"] ++ [ 
    "-UPIPE_SEARCH_DIR"
    "-DPIPE_SEARCH_DIR=\"${placeholder "drivers"}/lib/gallium-pipe\"" 
  ];
```
