From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sat, 04 Jun 2022 11:35:30 +0000
Message-ID: <82609.c1146592602@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-1146592602
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if you are the only one facing this issue, @jrgiacone. I just ran `polychromatic-tray-applet` to confirm this and the tray executed just fine. No failure had been encountered during this rather short testing period, as you had experienced.

Proof:
![image](https://user-images.githubusercontent.com/53710398/171997069-1f1f6c22-b3d2-4027-b0be-6ba7b5ccd8fc.png)

Logs (`-v`):
```
[openrazer] Initialising Device Manager...
Initialising AppIndicator3...
Initialised AppIndicator3
Loading device data...
[openrazer] Persistence read unnecessary for Razer Basilisk X HyperSpeed (Zone: main)
[openrazer] Persistence read unnecessary for Razer Basilisk X HyperSpeed (Zone: main)
Creating menus...
/nix/store/x2kw4c0kls347j5hxbjpghkrblwl0hqr-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:225: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)            # GTK3: Deprecated, no replacement!
- Razer Basilisk X HyperSpeed
Finished setting up applet.
```
