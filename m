From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchtext: init at 0.4.0
Date: Sun, 08 Dec 2019 17:19:01 +0000
Message-ID: <70655.c562971297@nixpkgs.nixlore.dev>
In-Reply-To: <70655@nixpkgs.nixlore.dev>
References: <70655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70655#issuecomment-562971297
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me:
```
builder for '/nix/store/1qz3pvwcsacyn6vn0ijml2zvzkw2y067-python3.7-torchtext-0.4.0.drv' failed with exit code 1; last 10 log lines:
      tests = self.loadTestsFromModule(package, pattern=pattern)
    File "/nix/store/3n4mnz8acknbgydi3dx15jmjns55avjf-python3.7-setuptools-41.6.0/lib/python3.7/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
      tests.append(self.loadTestsFromName(submodule))
    File "/nix/store/c2n0xp0j3nacr1l17lmrdzwp16ljsvll-python3-3.7.5/lib/python3.7/unittest/loader.py", line 191, in loadTestsFromName
      return self.loadTestsFromModule(obj)
    File "/nix/store/3n4mnz8acknbgydi3dx15jmjns55avjf-python3.7-setuptools-41.6.0/lib/python3.7/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
      tests.append(self.loadTestsFromName(submodule))
    File "/nix/store/c2n0xp0j3nacr1l17lmrdzwp16ljsvll-python3-3.7.5/lib/python3.7/unittest/loader.py", line 205, in loadTestsFromName
      test = obj()
  TypeError: batch() missing 2 required positional arguments: 'data' and 'batch_size'
cannot build derivation '/nix/store/3bdv4w02sh9cv3qc99s2c8b8h0z7gk2r-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 13 copied (27.7 MiB), 7.8 MiB DL]
error: build of '/nix/store/3bdv4w02sh9cv3qc99s2c8b8h0z7gk2r-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70655
1 package failed to build:
python37Packages.torchtext
```
