From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuk: 1.0.4 -> 1.2.14
Date: Fri, 13 Sep 2019 18:12:17 +0000
Message-ID: <68688.r288173111@nixpkgs.nixlore.dev>
In-Reply-To: <68688@nixpkgs.nixlore.dev>
References: <68688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68688#pullrequestreview-288173111
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this is wrapped correctly, or there's not argument validation done on inputs:
```
[nix-shell:~/.cache/nix-review/pr-68688]$ ./results/gnuk/bin/flash --help
Traceback (most recent call last):
  File "/nix/store/0l0fqr9c2ns04b3l7zh7xfa57rgw519q-gnuk-1.2.14-fsij/bin/.stlinkv2-wrapped", line 757, in <module>
    f = open(filename,'rb')
IOError: [Errno 2] No such file or directory: '--help'

[nix-shell:~/.cache/nix-review/pr-68688]$ ./results/gnuk/bin/stlinkv2 --help
Traceback (most recent call last):
  File "/nix/store/0l0fqr9c2ns04b3l7zh7xfa57rgw519q-gnuk-1.2.14-fsij/bin/.stlinkv2-wrapped", line 757, in <module>
    f = open(filename,'rb')
IOError: [Errno 2] No such file or directory: '--help'

[nix-shell:~/.cache/nix-review/pr-68688]$ ./results/gnuk/bin/unlock
ValueError('No ST-Link/V2 device found.', None)

[nix-shell:~/.cache/nix-review/pr-68688]$ ./results/gnuk/bin/unlock --help
stlinkv2.py [-h]: Show this help message
stlinkv2.py [-e]: Erase flash ROM
stlinkv2.py [-u]: Unlock flash ROM
stlinkv2.py [-s]: Show status
stlinkv2.py [-b] [-n] [-r] [-i] FILE: Write content of FILE to flash ROM
    -b: Blank check before write (auto erase when not blank)
    -n: Don't enable read protection after write
    -r: Don't reset after write
    -i: Don't test SPI flash
```
I'm leaning toward "this is intended behavior", but still seems odd
