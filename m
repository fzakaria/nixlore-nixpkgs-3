From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Sat, 23 May 2020 09:52:28 +0000
Message-ID: <77155.r417266364@nixpkgs.nixlore.dev>
In-Reply-To: <77155@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#pullrequestreview-417266364
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review fails with:

```
builder for '/nix/store/hpb8g409pf92l2zg1hwz6i9bkzin73r7-python3.7-pytorch-lightning-0.5.3.2.drv' failed with exit code 4; last 10 log lines:
  running install tests
  ============================= test session starts ==============================
  platform linux -- Python 3.7.7, pytest-5.3.5, py-1.8.1, pluggy-0.13.1 -- /nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3.7
  cachedir: .pytest_cache
  rootdir: /build/source, inifile: setup.cfg
  collected 0 items                                                              
  
  ============================ no tests ran in 0.00s =============================
  ERROR: file not found: test_running_test_pretrained_model
  
builder for '/nix/store/yray8z3h8lw93zsb5fb3c330zbrcqqzv-python3.8-pytorch-lightning-0.5.3.2.drv' failed with exit code 4; last 10 log lines:
  running install tests
  ============================= test session starts ==============================
  platform linux -- Python 3.8.2, pytest-5.3.5, py-1.8.1, pluggy-0.13.1 -- /nix/store/081w0sp7jnh33548cihj3a9y9jpn9b3s-python3-3.8.2/bin/python3.8
  cachedir: .pytest_cache
  rootdir: /build/source, inifile: setup.cfg
  collected 0 items                                                              
  
  ============================ no tests ran in 0.00s =============================
  ERROR: file not found: test_running_test_pretrained_model
  
cannot build derivation '/nix/store/6ybfn8l8xfcpdbpp7xi57yn6hrlybpk4-env.drv': 2 dependencies couldn't be built
[4 built (2 failed), 65 copied (1083.5 MiB), 202.0 MiB DL]
error: build of '/nix/store/6ybfn8l8xfcpdbpp7xi57yn6hrlybpk4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77155
2 packages failed to build:
python37Packages.pytorch-lightning python38Packages.pytorch-lightning

2 packages built:
python37Packages.test-tube python38Packages.test-tube
```
