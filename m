From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Fri, 03 Aug 2018 14:56:52 +0000
Message-ID: <44284.c410279586@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-410279586
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -f /home/[my name]/nixpkgs -iA [package]` would use the local nixpkgs but since the only change you did to your nixpkgs is merging the PR, it really wouldn't matter whether or not you used `-f` since the PR didn't add any new packages that should be useful to your needs. If you want to be consistent just alias `nix-env` and `nixos-rebuild` to `nix-env -f /home/[my name]/nixpkgs` and `nixos-rebuild -I nixpkgs=/home/[my name]/nixpkgs`. Though upgrading will need you to manually rebase the local repository.
