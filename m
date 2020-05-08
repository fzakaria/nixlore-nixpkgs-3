From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Fri, 08 May 2020 12:14:08 +0000
Message-ID: <86242.c625786533@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-625786533
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did so far:
- Bump ipfs-migrator to the latest released version (1.5.1): https://github.com/priegger/nixpkgs/commit/ec70d7cbc3c58c8db8bc45a810968b90a5c4ccc7
- Install it for the ipfs user on the system:
```
users.users."${config.services.ipfs.user}".packages = let
    rev = "ec70d7cbc3c58c8db8bc45a810968b90a5c4ccc7";
    sha256 = "1qfbjzbdz2idiin8z34gdmac3w65r2641fzgh69q068417smcd1n";
    nixpkgs = import (
      pkgs.fetchzip {
        url = "https://github.com/priegger/nixpkgs/archive/${rev}.tar.gz";
        inherit sha256;
      }) {};
  in
  [ nixpkgs.ipfs-migrator ];
```
- Migrate my repo (in the default path) using 
```
sudo -u ipfs env IPFS_PATH=/var/lib/ipfs /nix/store/b1h2fch7s0xc2mh93ks9zi0rx728zx3y-ipfs-migrator-1.5.1/bin/fs-repo-migrations
```
I can create a PR but I'm not sure if further steps (like documentation, ipfs service adjustments, genaming of the package to fs-repo-migrations) should be done, too.
