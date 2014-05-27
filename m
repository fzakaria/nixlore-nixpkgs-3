From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of grub timeout
Date: Tue, 27 May 2014 17:43:30 +0000
Message-ID: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Just collecting opinions for now._

This is based on a recent thread about `GRUB_HIDDEN_TIMEOUT`. So, basically, grub can do two kinds of timeout: menu timeout, and “hidden” one. This “hidden” timeout thing is just `sleep --interruptible` before displaying the menu (this will show a black screen letting you hit any key to get to the menu).

Currently NixOS grub module implements only ordinary timeout. I'd like to suggest to do what I have in all my grub configs (except for the box running NixOS) instead. Get rid of timeouts at all and put this instead:

```
if keystatus --shift ; then
    set timeout=-1
else
    set timeout=0
fi
```

That is, if you are holding shift during boot, show menu right away (and do not choose any entry automatically). If you are not holding shift, just boot the default entry.

To be extra safe (according to grub manual, not all devices support key status detection, for some reason):

```
if keystatus ; then
    if keystatus --shift ; then
        set timeout=-1
    else
        set timeout=0
    fi
else  # key status detection is not possible
    set timeout=5  # fallback default, might be adjustable
fi
```

So, what do you guys think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2776
