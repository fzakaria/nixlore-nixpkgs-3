From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: openssl: add ubuntu version symbols to openssl-steam
Date: Sun, 27 Nov 2016 23:47:25 +0000
Message-ID: <20721.c263156965@nixpkgs.nixlore.dev>
In-Reply-To: <20721@nixpkgs.nixlore.dev>
References: <20721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20721#issuecomment-263156965
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So no difference?

If you do:

```
nix-build -A steamPackages.steam-runtime
nm -D result/lib/x86_64-linux-gnu/libcrypto.so.1.0.0 | grep OPENSSL_1
```

Do you see the version symbols?  I see:

```
0000000000000000 A OPENSSL_1.0.0
0000000000000000 A OPENSSL_1.0.1
```

Do  you know if the game is 32-bit?
