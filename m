From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sun, 20 Jun 2021 13:36:43 +0000
Message-ID: <62832.c864556461@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-864556461
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 asked me to contribute what I use: 

This is in the `shell.nix` in my config repo:
```
  shellHook = ''
    rebuild () {
      sudo nixos-rebuild -I "nixpkgs=${sources.nixpkgs}" $@
    }
  '';
``` 

And this is in my aliases file:

```
rebuild () {
  cd ~/src/nix-depot && sudo echo "getting sudo early" && nix-shell --run "rebuild $@"
}
```
