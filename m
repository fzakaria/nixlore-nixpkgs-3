From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.telethon: 1.6.2 -> 1.8.0
Date: Tue, 02 Jul 2019 23:31:19 +0000
Message-ID: <64160.r257197992@nixpkgs.nixlore.dev>
In-Reply-To: <64160@nixpkgs.nixlore.dev>
References: <64160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64160#pullrequestreview-257197992
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64160` fails
python3Packages.pytest-mock is able to be built on master, I'm assuming this is a regression.

```
builder for '/nix/store/9ci9pfs54g8x2fcby9zhqw6ai6rzhrln-python3.7-pytest-mock-1.10.4.drv' failed with exit code 1; last 10 log lines:
  E       assert {} == {'bar': 4}
  E         Right contains 1 more item:
  E         {'bar': 4}
  E         Use -v to get the full diff

  test_detailed_introspection.py:4: AssertionError
  =========================== 1 failed in 0.05 seconds ===========================
  =========================== short test summary info ============================
  FAILED test_pytest_mock.py::test_detailed_introspection - Failed: nomatch: "*...
  ===================== 1 failed, 49 passed in 2.21 seconds ======================
cannot build derivation '/nix/store/9rr8p6yq0r266cj51hibcw9x07ksvcl5-python3.7-mautrix-telegram-0.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jl8fn3iszj4xnyf8vhgqp90qdjinz4na-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 30 copied (22.2 MiB), 4.1 MiB DL]
error: build of '/nix/store/jl8fn3iszj4xnyf8vhgqp90qdjinz4na-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64160
1 package failed to build:
mautrix-telegram
```
