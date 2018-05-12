From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Sat, 12 May 2018 13:26:32 +0000
Message-ID: <38208.c388555143@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-388555143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=076d67cc-9f67-4a80-86fe-7072e031687b)

Attempted: compactor

Partial log (click to expand)
```
                 from src/baseoutputwriter.cpp:15:
src/dnsmessage.hpp: At global scope:
src/dnsmessage.hpp:174:16: error: cannot declare field 'DNSMessage::dns' to be of abstract type 'CaptureDNS'
     CaptureDNS dns;
                ^~~
make[1]: *** [Makefile:1436: src/compactor-baseoutputwriter.o] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1059: all] Error 2
builder for '/nix/store/0r5brbfhm4dzk09nfzr5s97xjfjraipi-compactor-0.11.0.drv' failed with exit code 2
error: build of '/nix/store/0r5brbfhm4dzk09nfzr5s97xjfjraipi-compactor-0.11.0.drv' failed
```
