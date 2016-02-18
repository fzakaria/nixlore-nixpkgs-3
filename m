From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.12 -> 5.0.14
Date: Thu, 18 Feb 2016 09:10:42 +0000
Message-ID: <13052.c185612442@nixpkgs.nixlore.dev>
In-Reply-To: <13052@nixpkgs.nixlore.dev>
References: <13052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13052#issuecomment-185612442
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some symbol lookup errors for the `vboxsf` module:

```
machine# [  418.040274] GUEST-simple[4269]: [   51.516657] vboxsf: Unknown symbol VBoxGuest_RTMemTmpFree (err 0)
machine# [  418.070510] GUEST-simple[4269]: [   51.550784] vboxsf: Unknown symbol VBoxGuestIDCCall (err 0)
machine# [  418.114072] GUEST-simple[4269]: [   51.584893] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRequest (err 0)
machine# [  418.157066] GUEST-simple[4269]: [   51.626583] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexRelease (err 0)
machine# [  418.200566] GUEST-simple[4269]: [   51.674453] vboxsf: Unknown symbol VBoxGuest_RTLogRelGetDefaultInstanceEx (err 0)
machine# [  418.247612] GUEST-simple[4269]: [   51.724827] vboxsf: Unknown symbol VBoxGuest_RTErrConvertToErrno (err 0)
machine# [  418.293788] GUEST-simple[4269]: [   51.757008] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexCreate (err 0)
machine# [  418.538076] GUEST-simple[4269]: [   51.947108] vboxsf: Unknown symbol VBoxGuest_RTSemFastMutexDestroy (err 0)
machine# [  418.571405] GUEST-simple[4269]: [   52.044376] vboxsf: Unknown symbol VBoxGuest_RTMemContFree (err 0)
machine# [  418.604369] GUEST-simple[4269]: [   52.078844] vboxsf: Unknown symbol VBoxGuest_RTSemMutexRelease (err 0)
machine# [  418.643225] GUEST-simple[4269]: [   52.116604] vboxsf: Unknown symbol VBoxGuestIDCOpen (err 0)
machine# [  418.682803] GUEST-simple[4269]: [   52.152242] vboxsf: Unknown symbol VBoxGuest_RTAssertShouldPanic (err 0)
machine# [  418.714262] GUEST-simple[4269]: [   52.192677] vboxsf: Unknown symbol VBoxGuest_RTMemContAlloc (err 0)
machine# [  418.764407] GUEST-simple[4269]: [   52.230830] vboxsf: Unknown symbol VBoxGuest_RTSemMutexRequest (err 0)
machine# [  418.800998] GUEST-simple[4269]: [   52.272622] vboxsf: Unknown symbol VBoxGuest_RTSemMutexCreate (err 0)
machine# [  418.842220] GUEST-simple[4269]: [   52.310128] vboxsf: Unknown symbol VBoxGuest_RTMemTmpAllocTag (err 0)
machine# [  418.897593] GUEST-simple[4269]: [   52.360963] vboxsf: Unknown symbol VBoxGuest_RTSemMutexDestroy (err 0)
machine# [  418.951678] GUEST-simple[4269]: [   52.413927] vboxsf: Unknown symbol VBoxGuest_RTAssertMsg1Weak (err 0)
machine# [  418.994454] GUEST-simple[4269]: [   52.464830] vboxsf: Unknown symbol VBoxGuestIDCClose (err 0)
machine# [  419.221993] GUEST-simple[4269]: [   52.585917] vboxsf: Unknown symbol VBoxGuest_RTAssertMsg2Weak (err 0)
```

However, I'm not sure whether these are because of a bug in our tests or whether it's something else... I'll investigate/fix and merge this after getting some sleep :-)
