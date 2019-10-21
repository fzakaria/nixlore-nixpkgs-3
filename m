From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 21 Oct 2019 15:15:52 +0000
Message-ID: <68608.c544562600@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-544562600
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FelschR your best bet is running nixos-unstable to be honest, it's quite stable tbh, and if something actually breaks there's rollback :)

With `nix-channel` you should be able to switch like this:
```bash
nix-channel --add https://nixos.org/channels/nixos-unstable nixos
nixos-rebuild boot --upgrade
```

If you want some more manual control, you can build from a checked out git repo (the channels remote , `git://github.com/NixOS/nixpkgs-channels.git`, reflects the revision you get with `nix-channel`):
```bash
cd ~/path/to/nixpkgs
git checkout channels/nixos-unstable # or whatever commit you want :)
nixos-rebuild boot -I nixpkgs=./.
```

Hope that helps :)
