From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression in 'Howto keep multiple packages up to date at once'
Date: Thu, 14 Apr 2016 05:51:49 +0000
Message-ID: <14682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14682
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In following https://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once , after merging master,  a buildEnv with a ruby package in it blows up with:

``` sh
$ nix-env -iA pkgs.testEnv --show-trace
installing ‘test’
error: while evaluating the attribute ‘pkgs’ of the derivation ‘test’ at nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘meta.outputsToInstall’ at nixpkgs/pkgs/development/ruby-modules/bundler-env/default.nix:64:14:
attribute ‘outputsToInstall’ missing, at nixpkgs/pkgs/build-support/buildenv/default.nix:54:46
```
### Steps to reproduce

In `~/.nixpkgs/config.nix` have 

``` nix
{
 packageOverrides = pkgs_: with pkgs_; { 
    testEnv = with pkgs; buildEnv {
      name = "test";
      paths = [
        jekyll
      ];
    };
  };
}
```

And then do

`nix-env -iA pkgs.testEnv`
## Technical details
- System: NixOS: `master`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09.git.6802049M"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14682
