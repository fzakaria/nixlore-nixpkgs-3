From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 09:41:07 +0000
Message-ID: <85433.rc410111847@nixpkgs.nixlore.dev>
In-Reply-To: <85433.patch.b044d44b0670@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev> <85433.patch.b044d44b0670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#discussion_r410111847
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
> @@ -4,61 +4,88 @@ with haskellLib;
> [...]
> +    (pkgs.fetchpatch {
> +        url = https://gist.githubusercontent.com/mikesperber/0f2addaf3fbe97ffb4a5234d8711ba41/raw/e09e20998283c7195e82d546ba9266d290eb000d/gistfile1.txt;
> +        sha256 = "18clvli7vpqsqlf2f3qidn71738j9zdlpana6wha3x0dxwan5ly0";
> +    }) ];
>  
> -  tensorflow-proto = super.tensorflow-proto.override {
> -    inherit proto-lens proto-lens-protobuf-types;
> +  tensorflow-proto = (setSourceRoot "tensorflow-proto" (overrideCabal super.tensorflow-proto (drv: { src = tensorflow-haskell; }))).override {

These lines might be a little simpler if you moved the `overrideCabal` part into the `setSourceRoot` function.
