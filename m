From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Wed, 12 May 2021 22:17:32 +0000
Message-ID: <78967.rc631437086@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r631437086
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -866,4 +869,96 @@ rec {
> [...]
> +
> +      # Run this image as the given uid/gid
> +      config.User = "${toString uid}:${toString gid}";
> +      # Set the owner of the files to that user as well
> +      inherit uid gid;
> +
> +      # By default just starts a shell
> +      config.Cmd = [ "bash" ];

This should probably be easily overridable. I want to override it in my use case as I don't want to only be able to run containers interactively. Using `shellHook` to run a task means it only works when `.bashrc` is loaded which means it must be interactive.
