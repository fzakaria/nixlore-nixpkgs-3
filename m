From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.6 -> 1.13.7, go_1_12: 1.12.15 -> 1.12.16
Date: Sat, 01 Feb 2020 22:28:12 +0000
Message-ID: <78991.c581075809@nixpkgs.nixlore.dev>
In-Reply-To: <78991@nixpkgs.nixlore.dev>
References: <78991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78991#issuecomment-581075809
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit `aria2p` and `editorconfig-checker` are failing:
```
hash mismatch in fixed-output derivation '/nix/store/6ghdnnzr7w8ah9p6pym8mik67bp580jy-editorconfig-checker-2.0.2-go-modules':
  wanted: sha256:09b1v9gyh6827yqlfxxxq3lcqhd5snn3n7gdlbjmga3wyp2x4g2r
  got:    sha256:1iiv12ginb3ky739z7v8wf4z5lv24gmghbybs3lzay0kqn449n4x
cannot build derivation '/nix/store/dhickjqkym3hgr7ispji7yi7argwbnpj-editorconfig-checker-2.0.2.drv': 1 dependencies couldn't be built
builder for '/nix/store/k2x86lq0csx8gvbxd9yqzfl9x60k55d8-python3.8-aria2p-0.7.0.drv' failed with exit code 2; last 10 log lines:
    File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
    File "<frozen importlib._bootstrap>", line 991, in _find_and_load
    File "<frozen importlib._bootstrap>", line 961, in _find_and_load_unlocked
    File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
    File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
    File "<frozen importlib._bootstrap>", line 991, in _find_and_load
    File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked
  ModuleNotFoundError: No module named 'poetry'
```
For `editorconfig-checker`, I'm not sure how modules hash could change...

And `python3.7-python-hglib-2.6.1` is stuck on running install tests if I'm reading it correctly:
```
[1/47/50 built (2 failed), 79 copied (511.0/511.4 MiB), 202.0 MiB DL] building python3.7-python-hglib-2.6.1 (installCheckPhase): running install tests
```
(not changing for 30+ minutes)
