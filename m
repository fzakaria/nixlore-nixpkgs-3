From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Tue, 26 Jan 2021 08:51:18 +0000
Message-ID: <78967.rc564340778@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564076781@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564076781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564340778
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +      config.User = "1000:1000";
> +      # Set the owner of the files to that user as well
> +      uid = 1000;
> +      gid = 1000;
> +
> +      # Pass --login such that /etc/profile gets loaded
> +      # Use bashInteractive for tab completion support and such
> +      config.Entrypoint = [ "${bashInteractive}/bin/bash" "--login" ];

I agree we seem to have different use cases in mind, but we can probably support both.

 - use the nix-shell image to build something
 - use the nix-shell image as a developer environment

For building, we should invoke the `builder` with `args` and not wrongly assume `bashInteractive`.
For interactive use, I do think we should emulate the official bash image behavior.

Can't we support both?
