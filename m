From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 02:12:20 +0000
Message-ID: <43833.rc204268077@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc204221347@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc204221347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204268077
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -505,6 +505,10 @@ activatePackage() {
>          addToSearchPath _PATH "$pkg/bin"
>      fi
>  
> +    if [[ "$hostOffset" -eq 0 && -d "$pkg/bin" ]]; then
> +        addToSearchPath HOST_PATH "$pkg/bin"

The idea with `strictDeps = false` is things work as if we made each dependency every type of dependency, i.e. `buildInputs = nativeBuildInputs = ...`. In that case, `PATH` would indeed equal `HOST_PATH`.
