From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sat, 21 Jul 2018 20:45:55 +0000
Message-ID: <43833.rc204221347@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204221347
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

@Ericson2314 Does the name + logic look correct here? If so I might merge just this part into staging now & leave the patchshebang changes for later.

I wasn't sure whether HOST_PATH was a good name (and should we have a TARGET_PATH as well?)
