From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Tue, 06 Jul 2021 13:37:09 +0000
Message-ID: <1000.c874767285@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-874767285
X-GitHub-Login: the-mikedavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with home-manager:

```nix
# ~/.config/nixpkgs/home.nix
{ config, pkgs, ... }:
{
  # ..
  home.packages = with pkgs; [
    # ..
    aspell
    aspellDicts.en
  ];

  home.file.".aspell.conf".text = "data-dir ${pkgs.aspell}/lib/aspell";
  # ..
}
```

works without rebooting/relogging :+1:
