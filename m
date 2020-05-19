From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Tue, 19 May 2020 05:17:58 +0000
Message-ID: <86683.c630586092@nixpkgs.nixlore.dev>
In-Reply-To: <86683@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#issuecomment-630586092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with new upstream commits, some licensing pedantry, and a fix to the installation code that makes the desktop entry and manual page work.

There's now an exception being thrown in the integration tests (that somehow doesn't make them fail?) that I don't fully understand and should investigate further at some point:
```
nicotine-plus-unstable> Run nicotine as shell command                                         Traceback (most recent call last):
nicotine-plus-unstable> File "/nix/store/gpl8jbk7r4p9m7b9jmk5s7jym39p5cy2-nicotine-plus-unstable-2020-05-19/bin/.nicotine-wrapped", line 277, in <module>
nicotine-plus-unstable> run()
nicotine-plus-unstable> File "/nix/store/gpl8jbk7r4p9m7b9jmk5s7jym39p5cy2-nicotine-plus-unstable-2020-05-19/bin/.nicotine-wrapped", line 253, in run
nicotine-plus-unstable> app = frame.MainApp(data_dir, config, plugins, trayicon, hidden, bindip, port)
nicotine-plus-unstable> File "/nix/store/gpl8jbk7r4p9m7b9jmk5s7jym39p5cy2-nicotine-plus-unstable-2020-05-19/lib/python3.7/site-packages/pynicotine/gtkgui/frame.py", line 3730, in __init__
nicotine-plus-unstable> self.frame = NicotineFrame(data_dir, config, plugins, trayicon, start_hidden, bindip, port)
nicotine-plus-unstable> File "/nix/store/gpl8jbk7r4p9m7b9jmk5s7jym39p5cy2-nicotine-plus-unstable-2020-05-19/lib/python3.7/site-packages/pynicotine/gtkgui/frame.py", line 517, in __init__
nicotine-plus-unstable> self.downloads = Downloads(self)
nicotine-plus-unstable> File "/nix/store/gpl8jbk7r4p9m7b9jmk5s7jym39p5cy2-nicotine-plus-unstable-2020-05-19/lib/python3.7/site-packages/pynicotine/gtkgui/downloads.py", line 100, in __init__
nicotine-plus-unstable> cols[i].set_visible(self.frame.np.config.sections["columns"]["downloads_columns"][i])
nicotine-plus-unstable> IndexError: list index out of range
```
But it seems to work fine outside the build.
