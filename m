From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Sat, 29 Jun 2019 23:50:29 +0000
Message-ID: <58834.c506995244@nixpkgs.nixlore.dev>
In-Reply-To: <58834@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#issuecomment-506995244
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magenbluten @Lassulus I managed to get `osquery` building locally (didn't test `ceph` as a bunch of python2 deps appear to be broken on master atm) and it works perfectly fine when using the old build system (no cmake). I suspect this is because the cmake build doesn't create statically linked libraries.

According to the [install section](https://github.com/facebook/rocksdb/blob/master/INSTALL.md) it's recommended to simply use `make {shared,static}_lib` depending on what's needed.

I'd simply go back to the old build approach for rocksdb (and keep 6.1.2), however I'm not sure if I'm missing a reason why cmake is used now (and I probably just didn't manage to get the static lib building with cmake ^^).

Do you think using the old make-based approach makes sense or am I missing something? :)
