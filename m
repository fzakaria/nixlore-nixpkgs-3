From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/writers: actually run checks
Date: Tue, 28 May 2019 01:12:10 +0000
Message-ID: <62112.rc287901656@nixpkgs.nixlore.dev>
In-Reply-To: <62112.patch.9746fae57787@nixpkgs.nixlore.dev>
References: <62112@nixpkgs.nixlore.dev> <62112.patch.9746fae57787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62112#discussion_r287901656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -195,6 +198,23 @@ rec {
> [...]
> +  #   ''
> +  writeNix = name: text: pkgs.runCommand name {
> +    inherit text;
> +    passAsFile = [ "text" ];
> +  } ''
> +    ${pkgs.nix}/bin/nix-instantiate --parse --show-trace "$textPath"
> +    cp "$textPath" $out
> +  '';

This change seems to have nothing to do with the PR title
