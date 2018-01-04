From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb: fix missing modprobe dependency
Date: Thu, 04 Jan 2018 01:09:38 +0000
Message-ID: <33287.c355172611@nixpkgs.nixlore.dev>
In-Reply-To: <33287@nixpkgs.nixlore.dev>
References: <33287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33287#issuecomment-355172611
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modprobe` is called by the `ckb` package, not the service that manages it, so the change should be made there. In other words, this PR fixes the issue only when `ckb-daemon` is run by `systemd` rather than if it is run by any other means.

There only seems to be one occurrence of `modprobe` in the `ckb` source tree:

```
$ grep -r modprobe
src/ckb-daemon/usb_linux.c:    if(system("modprobe uinput") != 0)
```

It looks like this can be fixed with a simple patch to the source, changing `modprobe` to the absolute pathname of the binary.
