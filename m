From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fixes extraCommands for mkRootLayer.
Date: Thu, 24 May 2018 06:40:48 +0000
Message-ID: <40947.rc190479429@nixpkgs.nixlore.dev>
In-Reply-To: <40947.patch.902b0593be85@nixpkgs.nixlore.dev>
References: <40947@nixpkgs.nixlore.dev> <40947.patch.902b0593be85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40947#discussion_r190479429
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -16,6 +16,16 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>    };
>  
> +  runAsRootExtraCommands = pkgs.dockerTools.buildImage {
> +    name = "runAsRootExtraCommands";
> +    contents = [ pkgs.coreutils ];
> +    # The parens here are to create problematic bash to embed and eval. In case
> +    # this is *embedded* into the script (with nix expansion) the initial quotes
> +    # will close the string and the following parens are unexpected

You can also mention the issue you've opened
