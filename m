From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Tue, 17 Dec 2019 20:11:43 +0000
Message-ID: <75798.rc359004620@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r359004620
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/default.nix b/pkgs/development/web/woff2/default.nix
> @@ -15,16 +15,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}" ];
> +
>    propagatedBuildInputs = [ brotli ];
>  
>    # without this binaries only get built if shared libs are disable
> -  patchPhase = ''
> +  patchPhase = stdenv.lib.optionalString (!static) ''

```suggestion
  postPatch = stdenv.lib.optionalString (!static) ''
```
