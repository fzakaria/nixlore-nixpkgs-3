From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cide fails execute
Date: Sun, 28 Feb 2016 17:33:50 +0000
Message-ID: <13553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13553
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux 4.1.17 #1-NixOS SMP Sun Jan 31 19:23:48 UTC 2016 x86_64 GNU/Linux`
- System: `16.03pre76756.885acea (Emu)`
- Nix version: `nix-env (Nix) 1.11.1`
- Nixpkgs version: (master@eaed5598592ca8ccc05d9f09abcb4a27a06f1fb4) `16.03pre-git`
## Describe your issue here

This is a follow-up of #13485.

`pkgs.cide` builds fine, but cannot execute properly on my system (and within an isolated, created for the test virtual machine).

Here is a simple test case that fails to pass:
```
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ... }:
{
  name = "cide-exe-test";
  nodes = {
    thehost = { config, pkgs, ... }:
              {
                 environment.systemPackages = [ pkgs.cide ];
              };
  };
  testScript =
  ''
    startAll;
    $thehost->waitForUnit("default.target");
    $thehost->succeed("cide --version");
  '';
})
```
### Expected result
### Actual result
```
thehost# /nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
thehost#        from /nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
thehost#        from /nix/store/q4jlk1p6q0pmsd31w6b6wyv9mh1f23pf-cide-0.9.0-gems/bin/cide:16:in `<main>'
```
### Steps to reproduce

Given that the test describes before is in `test_cide.nix`:
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/eaed5598592ca8ccc05d9f09abcb4a27a06f1fb4.tar.gz nix-build test_cide.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13553
