From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS root pool import in initrd slow - 2 min 25 secs
Date: Thu, 19 Jul 2018 18:48:59 +0000
Message-ID: <43797.c406377663@nixpkgs.nixlore.dev>
In-Reply-To: <43797@nixpkgs.nixlore.dev>
References: <43797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43797#issuecomment-406377663
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the dmesg output, this seem the troublesome entries:

```
[    3.383341] random: lvm: uninitialized urandom read (4 bytes read)
[   92.268995] random: crng init done
[  146.299564] stage-1-init: importing root ZFS pool "tankSubi"...............................................................
[  160.134980] stage-1-init: Enter passphrase for 'tankSubi/encZFS':
```

As for the `crng init done` entry I found this on the web:

https://unix.stackexchange.com/questions/442698/when-i-log-in-it-hangs-until-crng-init-done

That might be the issue at hand.
