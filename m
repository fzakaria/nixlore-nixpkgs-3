From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 09:48:42 +0000
Message-ID: <15226.c217114663@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217114663
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's this line what's actually triggering it:

```
# Kill any remaining processes, just to be sure we're not taking any
# with us into stage 2. But keep storage daemons like unionfs-fuse.
pkill -9 -v -f '@'
```

... since the kernel code is explicitly checking for signals:

```
    if (signal_pending(current)) {
        if (mddev->pers->sync_request && !mddev->external) {
            printk(KERN_INFO "md: %s in immediate safe mode\n",
                   mdname(mddev));
            mddev->safemode = 2;
        }
        flush_signals(current);
    }
```
