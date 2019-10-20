From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdrtools: 3.02a06 -> 3.02a09
Date: Sun, 20 Oct 2019 16:03:59 +0000
Message-ID: <71405.c544265897@nixpkgs.nixlore.dev>
In-Reply-To: <71405@nixpkgs.nixlore.dev>
References: <71405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71405#issuecomment-544265897
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One has to eval locally because ofBorg eval ignores packages with `hydraPlatforms = [];` so:

```console
$ nix-review pr 71405 -p cdrtools --eval local
[...]
1 package were build:
cdrtools
[...]

$ ./results/cdrtools/bin/mkisofs --version
mkisofs 3.02a09 (x86_64-unknown-linux-gnu)

$ ./results/cdrtools/bin/cdrecord --version
Cdrecord-ProDVD-ProBD-Clone 3.02a09 (x86_64-unknown-linux-gnu) Copyright (C) 1995-2016 Joerg Schilling
```
