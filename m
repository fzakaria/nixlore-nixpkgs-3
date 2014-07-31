From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd: Kernel module configuration (options, blacklist, etc.) not applied
Date: Thu, 31 Jul 2014 20:12:10 +0000
Message-ID: <3261.c50812023@nixpkgs.nixlore.dev>
In-Reply-To: <3261@nixpkgs.nixlore.dev>
References: <3261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3261#issuecomment-50812023
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue 1: you should be able to write something like

```
... object = config.environment.etc."modprobe.d/nixos.conf".source;
```

to propagate the normal `modprobe.d/nixos.conf`.

Issue 2: agree it's easier to just filter them (though the initrd already has grep and xargs from busybox).
