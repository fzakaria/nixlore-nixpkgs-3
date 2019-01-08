From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Tue, 08 Jan 2019 19:31:12 +0000
Message-ID: <47451.c452423114@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452423114
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've managed to get Flashback to work with XMonad. It should also work with the default metacity/compiz but I haven't tried it yet. https://gist.github.com/chpatrick/f7e8c30026634d6344924c87c87a08d6

What do you think is the best way to integrate this?

The key thing was to set `XDG_DATA_DIRS` in the executable so that `gnome-flashback`, `gnome-panel` and the window manager are available. For some strange reason, `gnome-flashback` needs to be added twice like this `${gnome3.gnome-flashback}/share:${gnome3.gnome-flashback}/share/gsettings-schemas/gnome-flashback-3.28.0` otherwise its gsettings schemas will not be found (according to strace). Do you know why this might be?
