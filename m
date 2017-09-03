From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Sun, 03 Sep 2017 20:25:52 +0000
Message-ID: <17768.c326829043@nixpkgs.nixlore.dev>
In-Reply-To: <17768@nixpkgs.nixlore.dev>
References: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768#issuecomment-326829043
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2:
```
# First, the usual steps to install nix:
$ sudo mkdir /nix && sudo chown `id -u`.`id -g` /nix # create /nix
$ sudo -k                                            # give up root privileges
$ curl https://nixos.org/nix/install | bash          # install Nix
$ . $HOME/.nix-profile/etc/profile.d/nix.sh          # update PATH accordingly

# Then, 
$ nix-build '<nixpkgs/nixos>' -A config.system.build.nixos-install
$ sudo ./result/bin/nixos-install …
```
Please report back with success/problems.
