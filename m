From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 04:51:15 +0000
Message-ID: <46103.rc215494242@nixpkgs.nixlore.dev>
In-Reply-To: <46103.patch.a5f08c17e503@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev> <46103.patch.a5f08c17e503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#discussion_r215494242
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
> @@ -62,6 +62,30 @@ in
> [...]
>      , filepath, HTTP, network-uri, stdenv
>      }:
> +
> +    let
> +      urlPrefix = "http://yann.lecun.com/exdb/mnist/";
> +
> +      # File names relative to 'urlPrefix' and their sha256.
> +      fileInfos = [

I think using an attribute set here which maps file names to their hashes is a bit clearer and safer to use.

Note I do something similar in the [opencv package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/opencv/3.x.nix#L86).
