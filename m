From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 21:34:53 +0000
Message-ID: <85135.c613109489@nixpkgs.nixlore.dev>
In-Reply-To: <85135@nixpkgs.nixlore.dev>
References: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135#issuecomment-613109489
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Soundtoxin you are mixing QT and GTK based apps in your screenshots. I have transmission-remote-gtk working with the dark theme. I'm not sure how to narrow this down to you but here's the relevant configuration of my system:

```nix
    environment.systemPackages = with pkgs; [
      # ...
      gtk3
      gnome3.adwaita-icon-theme
      # ...
    ];
``` 

And manually set in my dotfiles:

```
export GTK_THEME=Adwaita:dark
```

EDIT: credit - https://wiki.archlinux.org/index.php/GTK#Themes
