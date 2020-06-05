From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSettings schema of installed software not available to gsettings program or dconf-editor
Date: Fri, 05 Jun 2020 06:16:28 +0000
Message-ID: <33277.c639281657@nixpkgs.nixlore.dev>
In-Reply-To: <33277@nixpkgs.nixlore.dev>
References: <33277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-639281657
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. `mutter` is another missing schema; there may be more, I just happened to run into this one.

I found this workaround:

```nix
  services.xserver.desktopManager.gnome3.sessionPath =
    [ pkgs.gnome3.gedit pkgs.gnome3.mutter ];
```
