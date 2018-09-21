From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk segmentation faul on macOS
Date: Fri, 21 Sep 2018 01:17:52 +0000
Message-ID: <47094.c423383162@nixpkgs.nixlore.dev>
In-Reply-To: <47094@nixpkgs.nixlore.dev>
References: <47094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47094#issuecomment-423383162
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to not finding themes - shouldn't a default be provided?

Workaround:
```
XDG_DATA_DIRS=$(nix-build '<nixpkgs>' -A gnome3.adwaita-icon-theme)/share nix run nixpkgs.transmission_gtk -c transmission-gtk
```
