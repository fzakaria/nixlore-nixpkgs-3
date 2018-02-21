From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix haxor news
Date: Wed, 21 Feb 2018 14:00:12 +0000
Message-ID: <35274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35274
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`haxor-news` was broken on unstable. This PR tries to fix this.

Unfortunately, running `nix-build -A haxor-news` fails and `nix-shell -A haxor-news` + a `export out=/tmp/tmpout; set -x; genericBuild` **succeeds**.

When passing `--pure` to `nix-shell`, it **fails** - get a bunch of errors:
```
======================================================================
FAIL: test_ask (test_hacker_news_cli.HackerNewsCliTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/yvxahn1hp58lfggh4xbhi48f96jnpfbm-python3.6-mock-2.0.0/lib/python3.6/site-packages/mock/mock.py", line 1305, in patched
    return func(*args, **keywargs)
  File "/home/m/archive/development/contrib/nixpkgs/haxor-news-0.4.3/tests/test_hacker_news_cli.py", line 43, in test_ask
    mock_hn_call.assert_called_with(self.limit)
  File "/nix/store/yvxahn1hp58lfggh4xbhi48f96jnpfbm-python3.6-mock-2.0.0/lib/python3.6/site-packages/mock/mock.py", line 925, in assert_called_with
    raise AssertionError('Expected call: %s\nNot called' % (expected,))
AssertionError: Expected call: ask(10)
Not called
```
Though I don't know why that happens.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35274
base-commit: 1e94ef5af39be1e2d1fa98779fd1b8657eaf84e3
