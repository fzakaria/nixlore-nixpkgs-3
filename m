From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tweet-hs: build broken on 18.03
Date: Wed, 27 Jun 2018 14:21:09 +0000
Message-ID: <42656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42656
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build of tweet-hs fails on 18.03.

### Steps to reproduce

$ nix-shell -p tweet-hs

Partial output:
```
copying path '/nix/store/c0yi43v7cv7cibhcjlazfq2ikzvwwbik-kan-extensions-5.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7n7ms0bchf6grwvxzmx9vdqj6ppqxnrj-lens-4.15.4' from 'https://cache.nixos.org'...
building '/nix/store/qmiy9vxvn0ny8g2v3qhs2w2zjx21nkpp-tweet-hs-1.0.1.35.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/3v8p0pvcplr3bfvrnh4fyqrqk2ddyl6f-ghc-8.2.2.

...

Running 1 test suites...
Test suite tweeths-test: RUNNING...

fastParse
  parses sample tweets wrong
  parses a config file the same way with the toml parser FAILED [1]

Failures:

  test/Spec.hs:18:
  1) fastParse parses a config file the same way with the toml parser
       uncaught exception: IOException of type NoSuchThing (/homeless-shelter/.cred.toml: openFile: does not exist (No such file or directory))
```

## Technical details

$ nix-shell -p nix-info --run nix-info\ -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.17, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132768.94d80eb7247"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42656
