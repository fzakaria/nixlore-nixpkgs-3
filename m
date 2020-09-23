From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uid-map gets corrupted by Unicode usernames
Date: Wed, 23 Sep 2020 08:23:24 +0000
Message-ID: <80426.c697213189@nixpkgs.nixlore.dev>
In-Reply-To: <80426@nixpkgs.nixlore.dev>
References: <80426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80426#issuecomment-697213189
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed when testing the example configuration of https://github.com/NixOS/nixpkgs/issues/80426#issue-566802577 in nixos-shell that it tries to remove the user on every activation:


```
% /nix/store/hk1np5bxy22awzdkb1hclvqiai5y23dm-nixos-system-nixos-21.03.git.3a3da0950d5/activate test
removing user ‘😛’
setting up /etc...
$ /nix/store/hk1np5bxy22awzdkb1hclvqiai5y23dm-nixos-system-nixos-21.03.git.3a3da0950d5/activate test
removing user ‘😛’
setting up /etc...
```

For simplicity it should tried the user name as a series of bytes instead of trying to decode it.
