From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AccountService reports incorrect info
Date: Thu, 08 Oct 2020 15:21:33 +0000
Message-ID: <84634.c705642918@nixpkgs.nixlore.dev>
In-Reply-To: <84634@nixpkgs.nixlore.dev>
References: <84634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84634#issuecomment-705642918
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that code right there is just what we're looking for.
One thing I can already assume is that, the default installation is going to have two sessions `xorg` and the default wayland one. `multiSession` should be true, but actually there's no session installed in a way that gdm is going to expect (in the environment of the running session) https://github.com/GNOME/gdm/blob/master/libgdm/gdm-sessions.c#L254. 
When I do `imports.gi.Gdm.get_session_ids().length` it's 0 in lookinglass. Maybe this changed and because of that we go further in the `||` uncovering the issues with `systemAccount || !localAccount` because accountsservice has the wrong info (maybe for a similar reason?).

I did this
```
nix-shell -p gobject-introspection -p gnome3.gdm -p gjs --run 'gjs -c "print(imports.gi.Gdm.get_session_ids().length)"'
```

and got `0`, but after doing 
```
environment.systemPackages = [
  config.services.xserver.displayManager.sessionData.desktops
];
```

I have `2` and the logout button shows.
