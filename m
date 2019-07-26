From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Fri, 26 Jul 2019 19:43:13 +0000
Message-ID: <60166.c515576288@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#issuecomment-515576288
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building armv7l on an aarch64 machine, I'm getting

```
builder for '/nix/store/s4n4a9s9zg0m2v2239zfay713rwkw09q-expand-response-params.drv' failed with exit code 1; last 9 log lines:
  unpacking sources
  patching sources
  configuring
  no configure script, doing nothing
  building
  Assembler messages:
  Error: unknown architecture `armv7-a'

  Error: unrecognized option -march=armv7-a
builder for '/nix/store/9v1pkwrhfwhg6wvgr3ka9krw04caikpd-patchelf-0.9.drv' failed with exit code 77; last 10 log lines:
  checking for a thread-safe mkdir -p... /nix/store/65sxp86ypi3ca914pq069blazwq9qzr1-bootstrap-tools/bin/mkdir -p
  checking for gawk... gawk
  checking whether make sets $(MAKE)... yes
  checking whether make supports nested variables... yes
  checking for style of include used by make... GNU
  checking for gcc... gcc
  checking whether the C compiler works... no
  configure: error: in `/build/patchelf-0.9':
  configure: error: C compiler cannot create executables
  See `config.log' for more details
cannot build derivation '/nix/store/jmsghzfyy114fsxpy046jmpb1nwz52x2-bootstrap-stage3-stdenv-linux.drv': 1 dependencies couldn't be
built
```
