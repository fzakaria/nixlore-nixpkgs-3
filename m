From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager: uses hardcoded path to ping
Date: Tue, 22 Mar 2016 12:05:37 +0000
Message-ID: <14103.c199781654@nixpkgs.nixlore.dev>
In-Reply-To: <14103@nixpkgs.nixlore.dev>
References: <14103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14103#issuecomment-199781654
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I don't know what exactly network-manager is trying to do, but I had a quick look through the nm source, and it seems like adding this to the preConfigure phase does the trick:

Refer to: https://github.com/peterhoeg/nixpkgs/blob/nm_ping/pkgs/tools/networking/network-manager/default.nix#L18-L19

```
substituteInPlace src/devices/nm-device.c --replace /usr/bin/ping /var/setuid-wrappers/ping
```

I have managed to build a new packge with this, but as I haven't figured out how to install that to the system profile for it to actually take effect, I haven't tested it yet.
