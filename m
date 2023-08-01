From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Tue, 01 Aug 2023 20:17:47 +0000
Message-ID: <64530.c1661027092@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-1661027092
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a difference between `nix-shell` and `nix shell`:

```console
$ nix-shell -p systemd pkgconfig --run 'pkg-config --libs libsystemd'
-L/nix/store/cfqfzy5k6l7b2f3bxy2zdhp9sjiw8ijd-systemd-249.5/lib -lsystemd
$ nix shell nixpkgs#systemd nixpkgs#pkgconfig -c pkg-config --libs libsystemd
Package libsystemd was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libsystemd' found
```
