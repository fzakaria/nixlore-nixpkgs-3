From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Tue, 14 Feb 2017 20:30:09 +0000
Message-ID: <22764.c279826378@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-279826378
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it's not ideal to use the full path, but there doesn't seem to be reliable way get the path of pkgs, `config.nix.nixPath` doesn't update as far as I can tell.

~~I also noticed this behaviour, is that expected?~~
```
$ nix-instantiate --eval -I nixpkgs=/tmp/foo -E '<nixpkgs>'  # /tmp/foo
$ nix-instantiate --eval -I nixpkgs=/tmp/foo -E '<nixpkgs/nixos>'  # /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos
```
