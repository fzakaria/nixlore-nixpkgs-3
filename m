From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: materia-theme: check boxes broken (at least in Firefox)
Date: Wed, 14 Mar 2018 11:04:53 +0000
Message-ID: <36827.c372983442@nixpkgs.nixlore.dev>
In-Reply-To: <36827@nixpkgs.nixlore.dev>
References: <36827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36827#issuecomment-372983442
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be wrong with Firefox not following symlinks.

Broken:
```
$ echo $XDG_DATA_DIRS
/run/opengl-driver/share:/etc/per-user-pkgs/nion/share:/home/nion/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
$ firefox
(/nix/store/2g3v5kdch5584cz31crhf11csvlcbsgr-firefox-unwrapped-58.0.2/lib/firefox-58.0.2/firefox:9845): Gtk-WARNING **: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
```

Works:
```
$ environment=`realpath ~/.nix-profile` export XDG_DATA_DIRS=`echo $XDG_DATA_DIRS | sed "s:/home/nion/.nix-profile:$environment:"`                                                                            

$ echo $XDG_DATA_DIRS 
/run/opengl-driver/share:/etc/per-user-pkgs/nion/share:/nix/store/63xzv3dxjxqjxgh2fzii6fb590182xax-user-environment/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share

$ firefox
```

There are no error messages left (and the checkboxes get drawn correctly) when the symlink of `/home/nion/.nix-profile` gets replaced with the actual path it eventually points to (after following a few symlinks).

So is this an upstream issue in Firefox?
