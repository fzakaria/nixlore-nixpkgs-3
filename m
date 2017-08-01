From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 12:01:16 +0000
Message-ID: <27536.rc130588313@nixpkgs.nixlore.dev>
In-Reply-To: <27536.patch.0c37778c2c17@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.patch.0c37778c2c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130588313
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -297,7 +297,7 @@ in rec {
>      initialPath = import ../common-path.nix { inherit pkgs; };
>      shell       = "${pkgs.bash}/bin/bash";
>  
> -    cc = import ../../build-support/cc-wrapper {
> +    cc = lib.callPackageWith {} ../../build-support/cc-wrapper {

What does this do?
