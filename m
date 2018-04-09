From: "daniel-barlow" <daniel-barlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Mon, 09 Apr 2018 16:05:00 +0000
Message-ID: <35194.c379804776@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-379804776
X-GitHub-Login: daniel-barlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough about RabbitMQ or about Darwin to identify root cause, but this package is broken on my MacOS High Sierra machine right now and I think the getconf changes here are involved

```
building '/nix/store/xn32vzxwi2zjk3831ngyr4ih7blmdqr7-getconf.drv'...
install: cannot stat '/nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/bin/getconf': No such file or directory
builder for '/nix/store/xn32vzxwi2zjk3831ngyr4ih7blmdqr7-getconf.drv' failed with exit code 1
cannot build derivation '/nix/store/v719hgkv7q4b25an086f5x12wg3bzn7w-rabbitmq-server-3.6.15.drv': 1 dependencies couldn't be built
```
Is `${stdenv.lib.getBin stdenv.cc.libc}/bin/getconf` supposed to exist everywhere or is it a glibc thing?
