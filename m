From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Mon, 21 Aug 2017 16:29:42 +0000
Message-ID: <28415.rc134277070@nixpkgs.nixlore.dev>
In-Reply-To: <28415.patch.ad8d5649a24b@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev> <28415.patch.ad8d5649a24b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#discussion_r134277070
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-wrapper.sh
> @@ -121,7 +121,7 @@ if [ "$NIX_@infixSalt@_DONT_SET_RPATH" != 1 ]; then
>      # It's important to add the rpath in the order of -L..., so
>      # the link time chosen objects will be those of runtime linking.
>      declare -A rpaths
> -    for dir in "${libDirs[@]}"; do
> +    for dir in ${libDirs+"${libDirs[@]}"}; do

Ugh. The ugliness of this kind of construct makes me seriously reconsider whether `set -u` is desirable.
