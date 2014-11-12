From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root and user got locked
Date: Wed, 12 Nov 2014 16:30:06 +0000
Message-ID: <4955.c62746889@nixpkgs.nixlore.dev>
In-Reply-To: <4955@nixpkgs.nixlore.dev>
References: <4955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4955#issuecomment-62746889
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is everything related to users:

``` nix
users.mutableUsers = false;

users.extraUsers.brian = {
  name = "brian";
  group = "users";
  uid = 1000;
  extraGroups = [ "wheel" ];
  createHome = true;
  home = "/home/brian";
  shell = "/run/current-system/sw/bin/zsh";
};

users.extraGroups.vboxusers.members = [ "brian" ];
```

I started off with `mutableUsers = true` to set my passwords but flipped it after I was finished. I then didn't touch anything related to users for a week or two until it broke yesterday.
