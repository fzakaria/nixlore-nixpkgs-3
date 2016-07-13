From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Wed, 13 Jul 2016 14:52:34 +0000
Message-ID: <13217.c232380339@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-232380339
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou Sorry to be a bother, but I'm still having trouble testing these docs. I get the same message as above, even after 

```
nix-channel --add  https://nixos.org/channels/nixos-unstable nixos
nixos-rebuild switch --upgrade
```

And with `/etc/nixos/configuration.nix`:

```
  services.emacs = {
    enable = true;
  };

  system = {
    stateVersion = "16.03";
    autoUpgrade = {
      enable = true;
      channel = "https://nixos.org/channels/nixos-unstable";
    };
  };
```
