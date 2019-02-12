From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Tue, 12 Feb 2019 17:37:30 +0000
Message-ID: <40367.c462857067@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-462857067
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--boot`  is just a convenience wrapper that expects `init` in a specific location and sets `Parameters=` accordingly

instead you can use the `Parameters-=` flag in `systemd-nspawn` directly and manually specify the location of `init`. The container will then boot without any changes

see `man systemd.nspawn`

```
       Parameters=
           Takes a space-separated list of arguments. This is either a command
           line, beginning with the binary name to execute, or – if Boot= is
           enabled – the list of arguments to pass to the init process. This
           setting corresponds to the command line parameters passed on the
           systemd-nspawn command line.
```

So instead of
```
systemd-nspawn --boot --directory=/root/tester
```

do
```
systemd-nspawn  --directory=/root/tester -- /run/current-system/sw/init
```
and the system should just boot.


See https://github.com/arianvp/nixos-stuff/blob/master/modules/containers-v2.nix#L65-L74 which is a full implementation of this idea by generation `systemd.nspawn` files
