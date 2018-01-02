From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSettings schema of installed software not available to gsettings program or dconf-editor
Date: Tue, 02 Jan 2018 07:35:22 +0000
Message-ID: <33277.c354714431@nixpkgs.nixlore.dev>
In-Reply-To: <33277@nixpkgs.nixlore.dev>
References: <33277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354714431
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ gsettings list-schemas | wc -l
99
```

I can assure you I didn't add 99 schemas in `services.xserver.desktopManager.gnome3.extraGSettingsOverridePackage`. There were already plenty of schemas right after installing the system.

The `XDG_DATA_DIRS` contains 46 entries, you can find its content at https://pastebin.com/PvS7VwKH. There are many directories mentioned in this var and many schemas seen by gsettings, but not all of them are listed. Notably, gedit and nautilus are absent from the list. The Tilix schema, for instance, has been in the list since it was installed.

It is why I think you are wrong wen you write "NixOS does not add the schema paths to environment’s `XDG_DATA_DIRS`". But I may be wrong thinking you are wrong. I'm puzzled because your explanations do not fit what I am experiencing...



When I add the gnome3.gedit package to extraGSettingsOverridePackage, gsettings is able to see its schemas, meaning that I can customize its settings globally (which is okay for me), also meaning that the bug mentioned in the mailing list seems to affect 17.09. But when we do not explicitly override the settings globally, the schemas are not available and the `gsettings set` is not usable as a user for the missing schemas (I don't care because I wanna configure my computer globally, but others certainly would like to allow their users to customize settings with the gsettings command).
