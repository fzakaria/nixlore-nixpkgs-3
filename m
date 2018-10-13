From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sat, 13 Oct 2018 08:59:44 +0000
Message-ID: <48301.c429524041@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429524041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=333fde18-476b-4227-8407-9013154060aa)

Attempted: monero-gui

Partial log (click to expand)
```
src/libwalletqt/Wallet.h:333:21: warning:   'quint64 Wallet::m_daemonBlockChainHeight' [-Wreorder]
     mutable quint64 m_daemonBlockChainHeight;
                     ^~~~~~~~~~~~~~~~~~~~~~~~
src/libwalletqt/Wallet.cpp:842:1: warning:   when initialized here [-Wreorder]
 Wallet::Wallet(Monero::Wallet *w, QObject *parent)
 ^~~~~~
make: *** [Makefile:1627: Wallet.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/8rimwvnlyr533vfxx5gcb7bv473x8r8v-monero-gui-0.12.3.0.drv' failed with exit code 2
error: build of '/nix/store/8rimwvnlyr533vfxx5gcb7bv473x8r8v-monero-gui-0.12.3.0.drv' failed
```
