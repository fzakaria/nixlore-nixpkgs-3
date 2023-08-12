From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Sat, 12 Aug 2023 03:40:07 +0000
Message-ID: <64530.c1675659550@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-1675659550
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem like pkg-config is picking up anything?
> 
> ```
> $ nix shell nixpkgs#systemd nixpkgs#pkgconfig nixpkgs#zlib -c pkg-config --list-all
> [ no output ]
> ```

> Seems to be a difference between `nix-shell` and `nix shell`:
> 
> ```
> $ nix-shell -p systemd pkgconfig --run 'pkg-config --libs libsystemd'
> -L/nix/store/cfqfzy5k6l7b2f3bxy2zdhp9sjiw8ijd-systemd-249.5/lib -lsystemd
> $ nix shell nixpkgs#systemd nixpkgs#pkgconfig -c pkg-config --libs libsystemd
> Package libsystemd was not found in the pkg-config search path.
> Perhaps you should add the directory containing `libsystemd.pc'
> to the PKG_CONFIG_PATH environment variable
> No package 'libsystemd' found
> ```

It seems to me that this should be another issue (possibly a nix issue?), since this issue is concerned with documenting pkg-config behaviour (or lackthereof) in `nix-env` and `nix-shell`, not `nix-shell` and`nix shell`. Curious behaviour, though. The same problem occurs with `nix develop`.

Seems numtide devshells remove a lot of the usual hooks which would ordinarily handle this. It probably works with the normal `mkShell`. Speaking of which... https://discourse.nixos.org/t/flakes-how-to-make-pkg-config-work-with-nix-shell/16305/2
