From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:34:22 +0000
Message-ID: <51180.rc237350419@nixpkgs.nixlore.dev>
In-Reply-To: <51180.rc237349993@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev> <51180.rc237349993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#discussion_r237350419
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -85,19 +85,15 @@ self: super:
> [...]
> -    nativeBuildInputs = attrs.nativeBuildInputs ++ [ python ];
> -  });
> -
>    libX11 = super.libX11.overrideAttrs (attrs: {
>      outputs = [ "out" "dev" "man" ];
>      configureFlags = attrs.configureFlags or []
>        ++ malloc0ReturnsNullCrossFlag;
> +    depsBuildBuild = [ buildPackages.stdenv.cc ];

No cpp? Woah that's weird. I could have sworn their once was.
