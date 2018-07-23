From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 04:06:57 +0000
Message-ID: <43833.rc204277452@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc204221347@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc204221347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204277452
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

@matthewbauer oh I'm definiely agreeing always define it. In the `strictDeps = false` cause it should just contain more entries, because more pkgs's `bin` directories will count. That's all.
