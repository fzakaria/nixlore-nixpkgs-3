From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Mon, 08 Dec 2014 17:30:35 +0000
Message-ID: <5264.c66152259@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66152259
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/3.12/apps/gnome-music/default.nix#L35 you are missing something like:

```
--prefix XDG_DATA_DIRS : "${gnome3.gnome_themes_standard}/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" 
```
