From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 19:37:15 +0000
Message-ID: <28029.rc132010838@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc132006489@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc132006489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r132010838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -107,6 +123,8 @@ rec {
>              ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
>              ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
>  
> +        } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != []) {

Well, more bash causes other problems too. I don't think its so clear cut.
