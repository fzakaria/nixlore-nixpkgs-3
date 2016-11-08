From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: startup failure when running under KDM
Date: Tue, 08 Nov 2016 01:31:55 +0000
Message-ID: <20157.c259018675@nixpkgs.nixlore.dev>
In-Reply-To: <20157@nixpkgs.nixlore.dev>
References: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157#issuecomment-259018675
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is also present on KDE, as well as Gnome3. That would leave the X server, right?

```
$ X -version

X.Org X Server 1.18.4
Release Date: 2016-07-19
X Protocol Version 11, Revision 0
Build Operating System: Linux 3.14.58 x86_64
Current Operating System: Linux nitox 4.8.6 #1-NixOS SMP Mon Oct 31 11:26:46 UTC 2016 x86_64
Kernel command line: BOOT_IMAGE=(hd0,msdos1)//kernels/rjzmvkd8amck704qmgykfp8ipxjgr6cs-linux-4.8.6-bzImage systemConfig=/nix/store/hs5r9wcynrwfxivz9xv05pm512zg2y9s-nixos-system-nitox-17.03-pre-7f94dc15cc5f2ae7 init=/nix/store/hs5r9wcynrwfxivz9xv05pm512zg2y9s-nixos-system-nitox-17.03-pre-7f94dc15cc5f2ae7/init loglevel=4 nomodeset resume=UUID=b3254264-6843-4eed-b817-81f692d2ca07
Build Date: 26 October 2016  10:08:19PM

Current version of pixman: 0.34.0
        Before reporting problems, check http://wiki.x.org
        to make sure that you have the latest version.
```

With a recent unstable update, I had gdm refuse to start (hence switched to kdm). I put that down to gdm 3.22 and incomplete wayland support, but maybe it's also related to this ...

I'll give it a try with a VM straight from current `unstable-channel`
