From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 14.04 systemd problems
Date: Sun, 27 Apr 2014 13:21:23 +0000
Message-ID: <2376.c41496360@nixpkgs.nixlore.dev>
In-Reply-To: <2376@nixpkgs.nixlore.dev>
References: <2376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2376#issuecomment-41496360
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I experienced some transient issues when upgrading to systemd 212:

```
$ sudo nix-channel --update   # going from systemd 203 -> 212
$ sudo nixos-rebuild test
[...]
stopping the following units: ModemManager.service [...]
Failed to stop remote-fs.target: Bad message
Failed to stop ModemManager.service: Bad message
Failed to stop systemd-udevd-control.socket: Bad message
Failed to stop systemd-udevd-kernel.socket: Bad message
[...lots more "Bad message"...]
```

So I got a lots of "Bad message" errors but still the activation seemed to succeed. I did another "nixos-rebuild test" run and got this:

```
$ sudo nixos-rebuild test
building Nix...
error: cannot start worker (reading from file: Connection reset by peer)
[...activation continues!...]
```

But still the services are stopped and then started (so it seems to cope well even with the error).

The third time "nixos-rebuild test" had no errors.

I didn't think of testing "systemd status" before now. Now it works.

The full log of the above is pasted here:

http://bpaste.net/show/240115

Note that there are errors in there due to redis not starting. But it doesn't seem to have anything to do with the upgrade itself.
