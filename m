From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Mon, 09 Sep 2019 18:13:54 +0000
Message-ID: <65925.c529601599@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-529601599
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't really help but this seems to work fine when initializing a VM from scratch, so I suppose what doesn't work is the action of (nixos-rebuild) switching while adding a new nameserver.
```
nix-build -E 'let pkgs = import <nixpkgs> {}; in with import <nixpkgs/nixos> {
configuration = {
users.extraUsers.root.initialHashedPassword = "";
virtualisation.graphics = false;
environment.systemPackages = with pkgs; [ vim ];
documentation.nixos.enable = false;
networking.networkmanager.enable = true;
networking.networkmanager.appendNameservers = [ "1.2.3.5.6" ];
}; }; vm' && rm ./nixos.qcow2 && ./result/bin/run-nixos-vm 
```
