From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Tue, 09 Jul 2019 15:40:39 +0000
Message-ID: <64530.c509695590@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-509695590
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs does not install headers and pkgconfig meta by default - only runtime dependencies are made available in $HOME/.nix-profile. If you need a development environment like you would get in a Nix builder, you can use nix-shell:

```
$ nix-shell -p systemd pkgconfig --run 'echo $PKG_CONFIG_PATH'
```
