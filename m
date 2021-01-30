From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Sat, 30 Jan 2021 01:36:00 +0000
Message-ID: <78967.rc567176108@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564076781@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564076781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r567176108
X-GitHub-Login: infinisil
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

I now changed it to have no entrypoint at all, however there's bash, all of coreutils and a special `buildDerivation` binary in the `PATH`. In addition, the `Cmd` is set to `[ "bash" ]`. I managed to get around the `--login` requirement by using `~/.bashrc` instead. This means by default you'll get a `nix-shell` environment, but you can also do any of
```
$ docker run -it <image> # nix-shell
$ docker run -it <image> bash # nix-shell
$ docker run -it <image> buildDerivation # build the derivation directly
$ docker run -it <image> bash -c 'buildDerivation && ls $out/bin' # builds derivation and lists the binaries it produced
