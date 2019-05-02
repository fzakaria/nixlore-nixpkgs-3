From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error setting facl: Operation not permitted returned trying to USB redirect in GNOME Boxes
Date: Thu, 02 May 2019 00:35:58 +0000
Message-ID: <60594.c488520791@nixpkgs.nixlore.dev>
In-Reply-To: <60594@nixpkgs.nixlore.dev>
References: <60594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60594#issuecomment-488520791
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The process outlined in that comment just needs to be turned into a module as mentioned in https://github.com/NixOS/nixpkgs/issues/39618

For people who want to use this now, they just need
```
environment.systemPackages = [ pkgs.spice-gtk ];
security.wrappers.spice-client-glib-usb-acl-helper.source = "${pkgs.spice-gtk}/bin/spice-client-glib-usb-acl-helper";
```

If they're using polkit.

If not they'll have to do what's outlined in https://github.com/NixOS/nixpkgs/blob/3e950d584c8186239809e4d101e70e083ea9e9e0/pkgs/development/libraries/spice-gtk/default.nix#L17

> Is there any ETA to a fix for this?

Not really. Usually someone has to lead and correct the issue for themselves in cases like this.
