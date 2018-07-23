From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 03:04:11 +0000
Message-ID: <43833.rc204272455@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc204221347@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc204221347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204272455
X-GitHub-Login: matthewbauer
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

Ok but it would still be easier to have HOST_PATH always defined - less conditionals. Eventually people should start changing patchShebangs to something like patchShebangsHost & patchShebangsBuild. It's annoying to have to special case each.
