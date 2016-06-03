From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 03 Jun 2016 03:41:05 +0000
Message-ID: <9903.c223483656@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-223483656
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this at e05dd52f3dc7c6a1c7d629ae5d68d24bfabaafa5 (current `channels/nixos-unstable`, which includes f7aed7a), and got an x-server crash trying to start `display-manager`:

```
Jun 02 22:56:22 alpha display-manager[1435]: (EE) Backtrace:
Jun 02 22:56:22 alpha display-manager[1435]: (EE) 0: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (OsSigHandler+0x29) [0x58ada9]
Jun 02 22:56:22 alpha display-manager[1435]: (EE) 1: /nix/store/68gvzfvm4886b4ni6wfl1j5n9di69zid-glibc-2.23/lib/libpthread.so.0 (__restore_rt+0x0) [0x7fc51e701e6f]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 2: /nix/store/j7905whx0620g4m56040rkjk53yq9zbk-ati-drivers-15.12-4.4.11/lib/xorg/modules/drivers/fglrx_drv.so (atiddxCheckXserverVersion+0x36a) [0x7fc519acf6fa]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 3: /nix/store/j7905whx0620g4m56040rkjk53yq9zbk-ati-drivers-15.12-4.4.11/lib/xorg/modules/drivers/fglrx_drv.so (atiddxSetup+0x4f) [0x7fc519acf24f]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 4: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (LoadModule+0x75d) [0x469a9d]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 5: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (xf86LoadModules+0x99) [0x4794a9]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 6: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (InitOutput+0x7f8) [0x479d18]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 7: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (dix_main+0x1da) [0x43c75a]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 8: /nix/store/68gvzfvm4886b4ni6wfl1j5n9di69zid-glibc-2.23/lib/libc.so.6 (__libc_start_main+0xf0) [0x7fc51db00770]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 9: /nix/store/jm0gll85vknylcfh69irfn89dr8w9lkq-xorg-server-1.17.4/bin/X (_start+0x29) [0x428089]
Jun 02 22:56:23 alpha display-manager[1435]: (EE) 10: ? (?+0x29) [0x29]
Jun 02 22:56:23 alpha display-manager[1435]: (EE)
Jun 02 22:56:23 alpha display-manager[1435]: (EE) Segmentation fault at address 0x0
Jun 02 22:56:23 alpha display-manager[1435]: (EE)
Jun 02 22:56:23 alpha display-manager[1435]: Fatal server error:
Jun 02 22:56:23 alpha display-manager[1435]: (EE) Caught signal 11 (Segmentation fault). Server aborting
```

Full log: [dm-ati_unfree.txt](https://github.com/NixOS/nixpkgs/files/296887/dm-ati_unfree.txt)
