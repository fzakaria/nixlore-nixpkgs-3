From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Sat, 06 Jan 2018 15:48:28 +0000
Message-ID: <30022.c355755309@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-355755309
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mickours, strange, i've added
```nix
{ # ...
  services.xserver.desktopManager.gnome3.sessionPath = [
    pkgs.glib_networking
    pkgs.json_glib
    pkgs.libgtop
    pkgs.packagekit
  ];
}
```
but my gnome session still breaks if i enable this extension.
