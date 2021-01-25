From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 22:24:40 +0000
Message-ID: <78967.rc564085127@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564085127
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +      # These folders should be writable
> +      extraCommands = "chmod +w -R tmp home";
> +
> +      # Don't run this image as root because many programs don't like that
> +      config.User = "1000:1000";
> +      # Set the owner of the files to that user as well
> +      uid = 1000;
> +      gid = 1000;

If the user has a different uid, this breaks directory volumes for them. For this reason Arion makes the user uid available to its modules, but that's not a "luxury" we have here. Nonetheless we could make it configurable, so it's solvable without forking Nixpkgs.
