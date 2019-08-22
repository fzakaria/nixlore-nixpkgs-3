From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Thu, 22 Aug 2019 08:27:08 +0000
Message-ID: <33282.c523804772@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-523804772
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar It does not work...
What I have tried so far in a VM:
* removing the user homedir + `nixos-rebuild switch --upgrade`
* changing `environment.etc."xdg/user-dirs.conf".text` to `environment.etc."xdg/user-dirs.dirs".text` + removing the user homedir + `nixos-rebuild switch --upgrade`
* changing `environment.etc."xdg/user-dirs.conf".text` to `environment.etc."xdg/user-dirs.default".text` + removing the user homedir + `nixos-rebuild switch --upgrade`

I am using Gnome as a DE and the following user-dirs structure:
```
environment.etc."xdg/user-dirs.conf".text = ''
    XDG_DESKTOP_DIR="$HOME/system/desktop"
    XDG_DOWNLOAD_DIR="$HOME/downloads"
    XDG_TEMPLATES_DIR="$HOME/system/templates"
    XDG_PUBLICSHARE_DIR="$HOME/system/public"
    XDG_DOCUMENTS_DIR="$HOME/documents"
    XDG_MUSIC_DIR="$HOME/media/music"
    XDG_PICTURES_DIR="$HOME/media/photos"
    XDG_VIDEOS_DIR="$HOME/media/video"
  '';
```
