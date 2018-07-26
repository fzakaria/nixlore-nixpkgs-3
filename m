From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Thu, 26 Jul 2018 21:52:38 +0000
Message-ID: <44047.c408246562@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-408246562
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick ask-around on IRC today and @acowley [replied](https://logs.nix.samueldr.com/nixos/2018-07-26#1532629505-1532628069;) with stuff I could try.

* * *

##### `tribler`

This PR "doesn't work for tribler". This points towards needing a bit of work for PyQt things. Though, since the new behaviour is *additional* to the previous behaviour, this means that it isn't inherently broken, it works exactly the way it works now.

What's happening is that it's searching relative to the python interpreter (understandably).

```
11998 lstat("/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2.7", {st_mode=S_IFREG|0555, st_size=7904, ...}) = 0
11998 access("/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/nix-support/qt-plugin-paths", F_OK) = -1 ENOENT (No such file or directory)
11998 access("/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/nix-support/qt-plugin-paths", F_OK) = -1 ENOENT (No such file or directory)
```

*Something* would need to be done to nudge the patch into looking relative to tribler... Except that tribler itself doesn't have a `qt-plugin-paths` entry; it is `python27Packages.pyqt5` that has it.

```
 $ ls -l /nix/store/fd21rmcwil26334bhcl69cqd0qz94l3d-python2.7-PyQt-5.10.1-dev/nix-support/qt-plugin-paths
-r--r--r-- 1 root root 511 Dec 31  1969 /nix/store/fd21rmcwil26334bhcl69cqd0qz94l3d-python2.7-PyQt-5.10.1-dev/nix-support/qt-plugin-paths
```

Thus, it may be required for the *additional nudging* to be done at that level, and not in the applications using `PyQt`. (Maybe with collaboration with an environment variable forcing a `qt-plugin-paths` file instead of detecting it?)

These are implementation details to implement *if the overall idea is right*; for now, it still seems to be right to me.

* * *

##### With a KDE desktop

> *18:13 &lt;acowley>* samueldr: My loose understanding of the problem was that integrating applications with a Plasma desktop was one of the breaking points. If the app insists on the plugins it was built with, and someone updates their desktop bringing in new plugin versions, then the two won't coexist happily. If the app relies on the environment for the plugins, then updating the desktop updates everything. 
> ...
> *18:16 &lt;acowley>* samueldr: Right, that's the frustrating bit. But it seems that the alternative caused worse breakage for KDE users than those of us who just got a missing plugin message. 

Uh, this is going to be hard to test with entire certainty. Though, I think I can do those test cases without too much pain (compiling all of KDE)

 * `build-vm` a nixos-18.03 graphical desktop using kde
     * execute the full path without nix-enving it
     * `nix-env` Qt Apps and run them
     * Somehow add it to the KDE menu (?)

Where *Qt Apps* are the two tribler and quaternion. First, using nixos-unstable clean, then with my patch.

If nothing breaks, *I may not be trying hard enough*. Another thing to try is to downgrade the Qt minor version (qt 5.11.0) to try to force a version mismatch. (So, in addition to this current patch, use 5.11.0 for testing purposes.)
