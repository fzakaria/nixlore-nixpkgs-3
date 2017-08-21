From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Mon, 21 Aug 2017 16:37:19 +0000
Message-ID: <28415.rc134278648@nixpkgs.nixlore.dev>
In-Reply-To: <28415.rc134277070@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev> <28415.rc134277070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#discussion_r134278648
X-GitHub-Login: Ericson2314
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

It is indeed ugly, but it really has helped me catch all sorts of bugs---and we've been changing stdenv and cc-wrapper more lately than we have in years. My takeaway then is the maintainability benefit is ongoing, but the ugliness is temporary, so it's a clear win.
