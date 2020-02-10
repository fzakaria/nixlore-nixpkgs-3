From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distribute `nixos-rebuild` with non-nixos nix distribution
Date: Mon, 10 Feb 2020 16:54:16 +0000
Message-ID: <44135.c584221163@nixpkgs.nixlore.dev>
In-Reply-To: <44135@nixpkgs.nixlore.dev>
References: <44135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44135#issuecomment-584221163
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkaito @Mic92 is this still working for you? 

when I run:
```
env NIXOS_CONFIG=$(pwd)/configuration.nix nix-shell -p '(nixos{}).nixos-rebuild' --run 'nixos-rebuild switch --target-host $MY_HOST'
```

I get the following error:
```
/nix/store/17843hfbsnyqxkjx6v7sdrln855npyll-nixos-rebuild/bin/nixos-rebuild: line 268: systemctl: command not found
building Nix...
unix_listener: path "/var/folders/dm/3dxc156d67l5241z0y2tt8h80000gn/T/nixos-rebuild.FS9L0q/ssh-130.211.114.86.iLXNmuqNiJwgmhy5" too long for Unix domain socket
/nix/store/17843hfbsnyqxkjx6v7sdrln855npyll-nixos-rebuild/bin/nixos-rebuild: line 343: /var/folders/dm/3dxc156d67l5241z0y2tt8h80000gn/T/nixos-rebuild.FS9L0q/nix/bin/nix-instantiate: cannot execute binary file: Exec format error
building the system configuration...
/nix/store/17843hfbsnyqxkjx6v7sdrln855npyll-nixos-rebuild/bin/nixos-rebuild: line 181: /var/folders/dm/3dxc156d67l5241z0y2tt8h80000gn/T/nixos-rebuild.FS9L0q/nix/bin/nix-instantiate: cannot execute binary file: Exec format error
```

looks to me like it might be similar to: https://github.com/NixOS/hydra/pull/641
