From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 23 Sep 2019 13:23:52 +0000
Message-ID: <69279.rc327111156@nixpkgs.nixlore.dev>
In-Reply-To: <69279.patch.a2ea9714f19d@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.patch.a2ea9714f19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r327111156
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -145,6 +150,14 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
>      '' + ''
>  
> +    BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \
> +    USER=homeless-shelter \
> +    bazel \
> +      --output_base="$bazelOut" \
> +      --output_user_root="$bazelUserRoot" \
> +      sync \

Didn't know about `sync`, what does it do here?
