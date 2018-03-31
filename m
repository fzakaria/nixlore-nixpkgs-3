From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: remove unnecessary patch
Date: Sat, 31 Mar 2018 08:35:16 +0000
Message-ID: <38066.c377676915@nixpkgs.nixlore.dev>
In-Reply-To: <38066@nixpkgs.nixlore.dev>
References: <38066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38066#issuecomment-377676915
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres That patch which sets `self.update_checker` to `None` doesn't prevent Calibre to search for updates and actually breaks some things:

1) Whether to search for updates or not is decided based on command line arguments. The part of the patch that I left untouched, sets the default value of that command-line argument so that updates are disabled. The command line argument is used as follows (https://github.com/kovidgoyal/calibre/blob/v3.20.0/src/calibre/gui2/update.py#L171):
```
        if not opts.no_update_check:
            self.update_checker = CheckForUpdates(self)
            self.update_checker.signal.update_found.connect(self.update_found,
                    type=Qt.QueuedConnection)
            self.update_checker.start()
```
Note that if update checking is disabled by the command line argument, no attribute `update_checker` is added to `self`. However, the patch that I removed, did add that attribute and set its value to `None`.

2) When closing Calibre, these lines are executed (https://github.com/kovidgoyal/calibre/blob/v3.20.0/src/calibre/gui2/ui.py#L975):
```
        if hasattr(self, 'update_checker'):
            self.update_checker.shutdown()
```
Note that if `self.update_checker` is `None`, this causes a run-time error. The unpatched Calibre version handles this so that `update_checker` is not an attribute of `self` when updates are disabled. So there is no need for any patching.

Those are the only two locations that refer to `update_checker`. Based on this, I'd say the patch can be removed as I did.

Calibre master branch was just modified so that this works even if `self.update_checker` is `None`. However, a) it's not yet in a release, b) the patch is still unnecessary.

The reason I asked why this was added is that I don't see any reason for the patch because Calibre works without it, and with it, it actually doesn't work. So I thought there's probably some reason that isn't clear to me. I guess the patch was fixing some issue that had existed in some older version of Calibre.
