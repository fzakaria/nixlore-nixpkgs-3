From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 23:18:43 +0000
Message-ID: <78967.rc564108858@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564076781@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564076781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564108858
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

Not sure I get the motivation. `nix-shell` is bash-based, but it's not an image for the purpose of executing bash. In this case, we need some way to source stdenv and execute shellHook when it starts, which I'm now doing by passing `--login` and writing the shell init to `/etc/profile`. Currently this allows you to either do `docker run -it <image>`, then run `genericBuild`, or you can also do
```
docker run -it <image> -c genericBuild
```
And this works, which I don't think would be the case with your suggestion.
