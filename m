From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cheese will not close once a video is recorded, causes spiked CPU usage.
Date: Sat, 02 Dec 2017 06:01:10 +0000
Message-ID: <15790.c348671157@nixpkgs.nixlore.dev>
In-Reply-To: <15790@nixpkgs.nixlore.dev>
References: <15790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15790#issuecomment-348671157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running cheese with `G_MESSAGES_DEBUG=all` environment variable revealed missing path to bubblewrap.

```
(cheese:15438): GnomeDesktop-DEBUG: Failed to launch script: Failed to execute child process “bwrap” (No such file or directory)
(cheese:15438): GnomeDesktop-DEBUG: Thumbnail script ('/nix/store/03b1njbh3p0akk5sqpplknarz6z8pl7l-totem-3.26.0/bin/totem-video-thumbnailer -s %s %u %o') failed for 'file:///home/jtojnar/Videos/Webcam/2017-12-02-053038.webm': Failed to execute child process “bwrap” (No such file or directory)
```

After patching `gnome_desktop`, user still needs to have thumbnailers (`gdk_pixbuf` and `totem`) installed, for now I have added them as dependencies like I did in #29970.

The infinite loop is still an upstream bug but with thumbnailers, it at least should not appear.
