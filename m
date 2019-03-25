From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 2019 03 25 monero 14.0.2
Date: Mon, 25 Mar 2019 11:44:06 +0000
Message-ID: <58250.c476161437@nixpkgs.nixlore.dev>
In-Reply-To: <58250@nixpkgs.nixlore.dev>
References: <58250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58250#issuecomment-476161437
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testing w/ ledger firmware 1.5.5 + ledger monero app 1.2.2

```
export NIXPKGS=`pwd`
nix-build $NIXPKGS -A monero-gui --run-env
monerod
```

```
[thedavidmeister@nixos:~/nixpkgs]$ nix-build $NIXPKGS -A monero-gui --run-env

[nix-shell:~/nixpkgs]$ monerod
2019-03-25 11:43:40.811     7f89bfa7bc40        INFO    global  src/daemon/main.cpp:287 Monero 'Boron Butterfly' (v0.14.0.2-unknown)
2019-03-25 11:43:40.811     7f89bfa7bc40        INFO    global  src/daemon/protocol.h:53        Initializing cryptonote protocol...
```

cli wallet also works
