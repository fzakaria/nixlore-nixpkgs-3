From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Fri, 25 Jan 2019 06:31:02 +0000
Message-ID: <11698.c457470560@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-457470560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just compiled racket from the source repository like this:
```
$ nix-shell '<nixpkgs>' -A racket
$ cd racket
$ make
```
After then when I run raco from the source tree:
```
./racket/bin/raco exe ~/git/nix-sysdig/src/nix-sysdig.rkt
```
I can execute the resulting binary:
```
./bin/nix-sysdig
```
I suspect our shell wrapper breaks the build. When looking at the binary as build by raco, I can see references to `/nix/store/6s4dh4qhvhizha301az88ip3v1p64z0q-racket-7.1/bin/racket`.
