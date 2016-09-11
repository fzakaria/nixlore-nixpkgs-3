From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 13:44:51 +0000
Message-ID: <17448.c246180998@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246180998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same with vlc:

```
vlc: symbol lookup error: /nix/store/vb3f9q77py8p71i3g3ch9s4vfg8xk8qs-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
```

That's clearly due to an impurity as

```
$ nix-store -qR $(which vlc) | grep qtbase
/nix/store/lcr4y1dqapr657wiza9gm3g06hcvdwn1-qtbase-5.6.1-1
/nix/store/s8ndp1d58d4la33pr6v1h1rz2slgldcf-qtbase-5.6.1-1-dev
```

@ttuegel: I'm getting this on and off for quite a long time. I thought it should've been resolved around #16255 and similar tickets, but apparently not, as it still happens for me on current 16.09 with a couple commits on top.
