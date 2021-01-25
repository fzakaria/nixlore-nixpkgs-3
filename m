From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 22:07:50 +0000
Message-ID: <78967.rc564076781@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564076781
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

This is different from the `bash` image, which has this entrypoint https://github.com/tianon/docker-bash/blob/master/5.1/docker-entrypoint.sh

When I try this in a normal session I get
```
$ bash --login echo foo
/run/current-system/sw/bin/echo: /run/current-system/sw/bin/echo: cannot execute binary file
```
Which seems to be a cryptic way of telling us that it's refusing to interpret an ELF executable as a script.

Passing a script does work
```
$ bash --login <(echo "echo hello") asdf
hello
```
So I think it should be like the official bash entrypoint.

The `Cmd` should probably be [`["bash"]`](https://github.com/tianon/docker-bash/blob/667f5e52f50ef8cdf3d03ab0aa86b9f90c77c726/5.1/Dockerfile#L127).

We'll need a test for this. You can add cases to `nixos/tests/docker-tools.nix`, based on a new example you can add to `pkgs/build-support/docker/examples.nix`.
