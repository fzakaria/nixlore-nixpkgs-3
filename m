From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: fixes extraCommands for mkRootLayer.
Date: Thu, 24 May 2018 06:42:40 +0000
Message-ID: <40947.rc190479770@nixpkgs.nixlore.dev>
In-Reply-To: <40947.patch.60737bd31985@nixpkgs.nixlore.dev>
References: <40947@nixpkgs.nixlore.dev> <40947.patch.60737bd31985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40947#discussion_r190479770
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -360,7 +360,9 @@ rec {
>      extraCommands ? ""
>    }:
>      # Generate an executable script from the `runAsRoot` text.
> -    let runAsRootScript = shellScript "run-as-root.sh" runAsRoot;
> +    let
> +      runAsRootScript = shellScript "run-as-root.sh" runAsRoot;
> +      extraCommandsScript = shellScript "extracommands.sh" extraCommands;

Could you call it `extra-commands.sh` since `run-as-root.sh` is "dashed"
