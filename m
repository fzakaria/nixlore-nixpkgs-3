From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm doesn't show a session chooser
Date: Sun, 21 Jan 2018 13:46:03 +0000
Message-ID: <34101.c359249548@nixpkgs.nixlore.dev>
In-Reply-To: <34101@nixpkgs.nixlore.dev>
References: <34101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34101#issuecomment-359249548
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [the patch we're using to modify the session lookup path](https://github.com/NixOS/nixpkgs/blob/69698ec11cc0619d84b14764fa9e708fe7e7223c/pkgs/desktops/gnome-3/core/gdm/sessions_dir.patch) is not working as expected.
I have verified this by testing the default paths with an ugly activationScripts hack in my configuration:
```nix
  system.activationScripts.etcX11sessinos = ''
    echo "setting up /etc/X11/sessions..."
    mkdir -p /etc/X11
    [[ ! -L /etc/X11/sessions ]] || rm /etc/X11/sessions
    ln -sf ${config.services.xserver.displayManager.session.desktops} /etc/X11/sessions
  '';
```
This allows gdm to find the installed desktop sessions.

/cc @jtojnar
