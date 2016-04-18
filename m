From: "Semptic" <Semptic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating nix-channel with sudo fails
Date: Mon, 18 Apr 2016 12:58:51 +0000
Message-ID: <14796.c211370391@nixpkgs.nixlore.dev>
In-Reply-To: <14796@nixpkgs.nixlore.dev>
References: <14796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14796#issuecomment-211370391
X-GitHub-Login: Semptic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx, but this leads to following warning:

```
# sudo -E nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’...
warning: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
downloading ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.09pre80183.551296a//nixexprs.tar.xz’... [6160/7141 KiB, 1223.9 KiB/s]
unpacking channels...
warning: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
```

Creating the group (with `sudo dscl . -create /Groups/nixbld` and rebooting) didn't help.

Will this cause problems?
