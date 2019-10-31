From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Thu, 31 Oct 2019 14:53:11 +0000
Message-ID: <72366.rc341184202@nixpkgs.nixlore.dev>
In-Reply-To: <72366.rc341178500@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.rc341178500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341184202
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -156,9 +156,11 @@ stdenv.mkDerivation {
> [...]
>        unset ldInner
> -    '') + ''
> +    '')
> +    # TODO make list below easier to customize without mass rebuild
> +    + ''
>  
> -      for variant in ld.gold ld.bfd ld.lld; do
> +      for variant in ld.gold ld.bfd ld.lld${optionalString (targetPlatform.useLLVM or false) " ld64.ldd"}; do

Yeah it's not necessary; I was just too busy fixing other things to move it out yet.
