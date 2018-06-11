From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Mon, 11 Jun 2018 13:39:20 +0000
Message-ID: <39665.c396246350@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-396246350
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, bind mounting the host resolv.conf readonly does allow me to to run nixos-enter:

```
mount -o bind,ro /etc/resolv.conf /mnt/etc/resolv.conf
nixos-enter -c "curl https://github.com" | head
setting up /etc...
/nix/store/zm1cn7di1zcapka1jlr9w4p714sl3jxq-openresolv-3.9.0/libexec/resolvconf/libc: line 230: /etc/resolv.conf: Read-only file system
... lots of expected html output ...
```

So now nixos-enter fails to generate the resolv.conf (and a working bind mounted one gets used) as it's readonly. Unfortunately the same doesn't seem to be true for nixos-install strangely enough (the overlay still fails to install), not sure why.

I could however do:

```
nixos-enter -c "bash"
... enable the overlay again ...
mkdir /tmp
nixos-rebuild switch
```

I get some errors from the above but it does install the overlay package. In general there seems to be a dns resolution problem during nixos-install (if dns is required by the build, like doing a curl from the Makefile) and also when doing nixos-enter. In my case I was using the unstable image: `nixos-minimal-18.09pre140958.696c6bed4e8-x86_64-linux.iso`.
