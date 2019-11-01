From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm services are missing
Date: Fri, 01 Nov 2019 22:24:20 +0000
Message-ID: <31840.c548970859@nixpkgs.nixlore.dev>
In-Reply-To: <31840@nixpkgs.nixlore.dev>
References: <31840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31840#issuecomment-548970859
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS uses upstream mdadm systemd services since version 19.09. Closing.

But I still think NixOS lack some mdadm support in the initrd that other distros have, so I'm running with this snippet to ensure degraded arrays can be used for rootfs:

```
  boot.initrd.preLVMCommands = ''
    for dev in /dev/md*; do
        if [ -b "$dev" ]; then
            mdadm --run "$dev"
        fi
    done
  '';
```

But that is for another issue. About the initrd.
