From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 24 Nov 2019 02:37:55 +0000
Message-ID: <71283.c557852043@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-557852043
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.
Great to hear that @henrytill !
I just very recently finished my own setup to a degree I'm content with, it uses
```
jack2 (w/o dbus) -> zita-ajbridge -> snd-aloop -> module-alsa-(source/sink) -> pulseaudio
```
so that a system-run jack and a user-run pulseaudio work independently from each other, which works and sounds very well. (module-jack-sink wasn't reliable enough in my tests.)

My configs also include
- linux-5.2.21-rt13
- supercollider-with-plugins
- systemd-based superdirt
- vim-tidal
- tidalcycles helper scripts
- and other niceties.

I hope to find the time to push all of it in the next days to then further refine it to modules & overlays that can be successively merged into nixpkgs.
