From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add pitivi, gstreamer powered non-linear video editor
Date: Wed, 26 Mar 2014 22:06:51 +0000
Message-ID: <2001.c38746403@nixpkgs.nixlore.dev>
In-Reply-To: <2001@nixpkgs.nixlore.dev>
References: <2001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2001#issuecomment-38746403
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong: Thanks for adding this. I've had pitivi in the back of my head for a long time (wanted to have it in nixpkgs).

Could you add `${gtk3}/share` to XDG_DATA_DIRS? That'd get rid of this message (and stop pitivi from dying):

```
(.pitivi-wrapped:17961): GLib-GIO-ERROR **: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```

when clicking "Browse Projects" in the startup window.

Hm, there's still some missing icons (several icons with red 'X's). So many in fact I think it's quite unuseable :-/  (which button is play, pause or fast-forward!?)

I'm testing this in KDE if that matters, running from ./result/bin/pitivi.
