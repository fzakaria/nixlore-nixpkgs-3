From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Mon, 01 Jan 2018 23:55:51 +0000
Message-ID: <26883.rc159166512@nixpkgs.nixlore.dev>
In-Reply-To: <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev> <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#discussion_r159166512
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -176,11 +189,14 @@ rec {
>      bootstrapTools = runCommand "bootstrap-tools.tar.xz" {} "cp ${build}/on-server/bootstrap-tools.tar.xz $out";
>    };
>  
> -  bootstrapTools = import ./bootstrap-tools { inherit system bootstrapFiles; };
> +  bootstrapTools = import ./bootstrap-tools {
> +    inherit (hostPlatform) system;

~~This will now be built on the platform the stdenv's host platform. For native, this makes so difference, but for cross it does mean we would have permanently enqueued derivations, unless we add builders for those platforms.~~
