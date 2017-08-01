From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 14:18:27 +0000
Message-ID: <27536.rc130620081@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130588313@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130588313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130620081
X-GitHub-Login: Ericson2314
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

It adds the override field so I can replace cc while leaving everything else the same. Probably should add a note for that.
