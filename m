From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Fri, 20 Mar 2020 22:24:30 +0000
Message-ID: <82422.c601936013@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-601936013
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's any help, confirmed that the same issue still persists in e8701fe486266edc600abb1f7399a48779cab995.

Also this is what I'm using as a workaround to pin my NixOS to an earlier version that still has a working flatpak (running flatpak v1.4.x), a21c2fa3ea2b88e698db6fc151d9c7259ae14d96:

```
$ nix-channel --add https://github.com/NixOS/nixpkgs/archive/a21c2fa3ea2b88e698db6fc151d9c7259ae14d96.tar.gz nixos
$ nix-channel --update
$ nixos-rebuild switch
```
