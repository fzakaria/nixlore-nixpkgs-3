From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sat, 21 May 2016 13:53:39 +0000
Message-ID: <14874.c220779002@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-220779002
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env`ing my user environment (which contains ~ 7GB) often crashes 5-10 times due to network issues. 

I now run it in a shell loop:

``` bash
$ (echo -n "started: "; date -R) >> nix-env.log; for i in `seq 1 20`; do nix-env -ikA nixpkgs.mainEnv && break; (echo -n "crashed $i: "; date -R) >> nix-env.log; echo RESTARTING $i IN 5s..; sleep 5; done; (echo -n "finished: "; date -R) >> nix-env.log

$ cat nix-env.log
started: Sat, 21 May 2016 14:17:46 +0100
crashed 1: Sat, 21 May 2016 14:18:23 +0100
crashed 2: Sat, 21 May 2016 14:21:37 +0100
crashed 3: Sat, 21 May 2016 14:22:56 +0100
crashed 4: Sat, 21 May 2016 14:24:30 +0100
crashed 5: Sat, 21 May 2016 14:32:36 +0100
crashed 6: Sat, 21 May 2016 14:39:48 +0100
finished: Sat, 21 May 2016 14:44:29 +0100
```
