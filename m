From: "nalck" <nalck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Sun, 29 Sep 2019 17:17:37 +0000
Message-ID: <53111.c536322055@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-536322055
X-GitHub-Login: nalck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding here because I believe my case is related:

While testing GNOME apps, I noticed that gnome-podcasts would download but not play anything. When launched from the terminal `$ gnome-podcasts` or from the Alt + F2 launcher with `gnome-podcasts` audio playback worked normally. The Activities overview launcher and `$ gapplication launch org.gnome.Podcasts` both failed to play audio.

After that exploration, I added this `~/.local/share/applications/org.gnome.Podcasts.desktop` file:

```
[Desktop Entry]
Name=Podcasts
Comment=Find and listen to internet radio stations
Exec=gnome-podcasts
Icon[gl]=org.gnome.Podcasts
Icon=org.gnome.Podcasts
Terminal=false
Type=Application
Categories=AudioVideo;Audio;Player;GNOME;
Keywords=podcast;internet;radio;music;
StartupNotify=true
```

I then restarted GNOME Shell by doing Alt + F2 `restart`, and audio playback when launched from Activities worked as expected. The `gapplication` method as above still failed, however.
