From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.galera: 25.3.24 -> 25.3.26
Date: Wed, 12 Dec 2018 09:36:18 +0000
Message-ID: <51902.c446522877@nixpkgs.nixlore.dev>
In-Reply-To: <51902@nixpkgs.nixlore.dev>
References: <51902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51902#issuecomment-446522877
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @matthewbauer
with phase postInstall error build:
```
gcs flags:
CFLAGS: -std=c99 -fno-strict-aliasing -pipe
CXXFLAGS: -pipe -Wno-long-long -Wno-deprecated -ansi
CCFLAGS: -g -O3 -DNDEBUG -m64 -pthread -fPIC -Wall -Wextra -Wno-unused-parameter -Wno-missing-field-initializers -Wno-variadic-macros
CPPFLAGS: -I/nix/store/p1k3k8blzm5xbc27jwl5778vwz3wx0bl-asio-1.10.8/include -I/nix/store/bvs7qnz048qds1828sqbj3xc7z3gcb79-boost-1.67_0-dev/include -I/nix/store/vfkzqr1zf2wqhvvzc8ndii88xfhmblk7-check-0.12.0/inc$
scons: done reading SConscript files.
scons: Building targets ...
scons: *** Do not know how to make File target `install' (/build/source/install).  Stop.
scons: building terminated because of errors.
```
