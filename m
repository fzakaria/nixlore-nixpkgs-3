From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 22 Apr 2020 12:54:50 +0000
Message-ID: <14168.c617761652@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-617761652
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @worldofpeace, the shell was the problem.

I was using zsh but it was not present on /etc/shells, to fix this I added to `/etc/configuration.nix`:

```sh
  users.extraUsers.adisbladis = {
    shell = pkgs.zsh;
  };    
  programs.zsh.enable = true;
```
I also found that  `users.mutableUsers = true;` so i used chsh but this is probably related to other issues I was having:

```sh
sudo chsh myuser --shell `which zsh`
```

Just to answer your previous question, I did upgrade by changing /etc/configuration.nix and channel, after I issued `sudo nix-build upgrade` to simply put.
