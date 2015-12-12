From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager display not working
Date: Sat, 12 Dec 2015 18:33:34 +0000
Message-ID: <11643.c164174720@nixpkgs.nixlore.dev>
In-Reply-To: <11643@nixpkgs.nixlore.dev>
References: <11643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11643#issuecomment-164174720
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow whats happening there..do you even have a loopback interface?

Running virt-manager with --debug gives me this:

```
  File "/nix/store/lb5k52aq5yqa1157idrdag8kvzfg2mps-virt-manager-1.2.1/share/virt-manager/virtManager/autodrawer.py", line 286, in do_size_allocate
    self.set_allocation(tmpalloc)
TypeError: argument allocation: Expected Gdk.Rectangle, but got gi.repository.cairo.RectangleInt
```

Trying to upgrade it to the latest version, maybe that helps.
