From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix shell in ammonite package #68151
Date: Sun, 01 Dec 2019 06:23:38 +0000
Message-ID: <73905.c560063901@nixpkgs.nixlore.dev>
In-Reply-To: <73905@nixpkgs.nixlore.dev>
References: <73905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73905#issuecomment-560063901
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on macOS. Seems to work.

```
> nix-shell -E 'with import ./default.nix {}; mkShell { buildInputs = [ ammonite fish ]; }'
these derivations will be built:
  /nix/store/3gzk5ycx0akp04jr1hfhw5ppmns15ww8-ammonite-1.7.4.drv
these paths will be fetched (293.54 MiB download, 1103.47 MiB unpacked):
  […]

[nix-shell:~/Dev/Nix/nixpkgs]$ fish
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
fish prompt> amm
Loading...
Compiling (synthetic)/ammonite/predef/interpBridge.sc
Compiling (synthetic)/ammonite/predef/replBridge.sc
Compiling (synthetic)/ammonite/predef/sourceBridge.sc
Compiling (synthetic)/ammonite/predef/frontEndBridge.sc
Compiling (synthetic)/ammonite/predef/DefaultPredef.sc
Welcome to the Ammonite Repl 1.7.4
(Scala 2.13.1 Java 1.8.0_222)
If you like Ammonite, please support our development at www.patreon.com/lihaoyi
@
```
