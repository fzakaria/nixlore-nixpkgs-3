From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: font-manager looks terrible
Date: Fri, 30 Dec 2016 10:28:03 +0000
Message-ID: <21454.c269755768@nixpkgs.nixlore.dev>
In-Reply-To: <21454@nixpkgs.nixlore.dev>
References: <21454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21454#issuecomment-269755768
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An obvious solution seems to be that such icon themes, which are also user dependent need to be configured as part of the user definition as a default (where the ssh public key is defined). If the user then changes the configuration at run-time, it should select another one (but only if that wouldn't fail). Additionally, a wrong run-time configuration should report a message with meta-data as to what the previously configured Nix attribute was which was used to configure it in the first place. 

Now, this scope might be a bit big, but that's what I would like to see. Having a system in which every application just doesn't work out of the box is not an interesting proposition. 

One could argue that this should be fixed in GTK3, though.

How are we going to make progress on this?   

After I installed `nixos.gnome3.adwaita-icon-theme`, this is the result:
![image](https://cloud.githubusercontent.com/assets/23479333/21563499/5447ff3e-ce83-11e6-945d-a013babbebf3.png)

```
[WARNING 11:29:27] Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
[WARNING 11:29:28] [Gtk] Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.This may indicate that pixbuf loaders or the mime database could not be found.
```

So, we still get `WARNING` output, but it already looks better.
