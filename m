From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/writers: actually run checks
Date: Tue, 28 May 2019 05:54:38 +0000
Message-ID: <62112.rc287938613@nixpkgs.nixlore.dev>
In-Reply-To: <62112.rc287901656@nixpkgs.nixlore.dev>
References: <62112@nixpkgs.nixlore.dev> <62112.rc287901656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62112#discussion_r287938613
X-GitHub-Login: lassulus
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

ah whupps, this WIP and shouldn't be here (^o^;
