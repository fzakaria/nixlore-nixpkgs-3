From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sun, 22 Apr 2018 16:01:28 +0000
Message-ID: <39310.c383391926@nixpkgs.nixlore.dev>
In-Reply-To: <39310@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#issuecomment-383391926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39310&attempt_id=6f5b89e6-cd29-43a0-8ba6-8243467f2b3f)

Attempted: altcoins.bitcoin-unlimited, altcoins.bitcoin-xt

Partial log (click to expand)
```
                                                  ^~~~~
./leveldbwrapper.h:155:63: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool WriteBatch(CLevelDBBatch& batch, bool fSync = false) throw(leveldb_error);
                                                               ^~~~~
./leveldbwrapper.h:163:17: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
     bool Sync() throw(leveldb_error)
                 ^~~~~
  CXX      test/test_bitcoin-compactblockprocessor_tests.o
building of '/nix/store/mjkhqgn5avp60ryc3rwsr1lpn58is5v9-bitcoin-xt-0.11H.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/mjkhqgn5avp60ryc3rwsr1lpn58is5v9-bitcoin-xt-0.11H.drv' failed
```
