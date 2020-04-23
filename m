From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] linux: really remove 5.5
Date: Thu, 23 Apr 2020 21:23:31 +0000
Message-ID: <85845.c618679657@nixpkgs.nixlore.dev>
In-Reply-To: <85845@nixpkgs.nixlore.dev>
References: <85845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85845#issuecomment-618679657
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's around 6.3GiB "total-vm", I'm never confident with those numbers and how they map to actual RAM use.

Let's run it locally:
```
TIME=\n → exit status: %x\n → user: %U, system: %S, elapsed: %E\n → cpu: %P, max mem: %M, avg mem: %t, unshared: %D\n → I/O: <I:%I O:%O>, sock: <r:%r s:%s>

.../nixpkgs/nixos-20.03 $ time ~/tmp/ofborg/ofborg/src/outpaths.nix --show-trace
...
 → exit status: 0
 → user: 226.35, system: 6.38, elapsed: 8:01.42
 → cpu: 48%, max mem: 21833600, avg mem: 0, unshared: 0
 → I/O: <I:0 O:8>, sock: <r:0 s:0>
```
Ignore the time elapsed, as it was waiting on input in a `less`.
```
  %M   maximum resident set size in KB
```
```
irb(main):002:0> 21833600.0 / 1024 / 1024
=> 20.8221435546875
```
That explains it.
