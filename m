From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vagrant: broken due incorrect bundler version
Date: Mon, 12 Mar 2018 20:52:55 +0000
Message-ID: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rubygems bundles bundler 1.16.1 while we still use bundler 1.14.6 in `buildRubyGems`:

### Steps to reproduce
```console
$  vagrant plugin update
Updating installed plugins...
Bundler, the underlying system Vagrant uses to install plugins,
reported an error. The error is shown below. These errors are usually
caused by misconfigured plugin installations or transient network
issues. The error from Bundler is:
conflicting dependencies bundler (= 1.14.6) and bundler (= 1.16.1)
  Activated bundler-1.16.1
  which does not match conflicting dependency (= 1.14.6)
  Conflicting dependency chains:
    bundler (= 1.16.1), 1.16.1 activated
  versus:
    bundler (= 1.14.6)
  Gems matching bundler (= 1.14.6):
    bundler-1.14.6
```
workaround is the following default.nix:
```nix
with import <nixpkgs> {
  overlays = [
    (self: super: {
      bundler = super.bundler.overrideAttrs (old: {
        name = "bundler-1.16.1";
        src = super.fetchurl {
          url = "https://rubygems.org/gems/bundler-1.16.1.gem";
          sha256 = "1s2nq4qnffxg3kwrk7cnwxcvfihlhxm9absl2l6d3qckf3sy1f22";
        };
      });
    })
  ];
};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    vagrant
  ];
}
```
```console
$ nix-shell --command 'vagrant plugin update'
Updating installed plugins...
All plugins are up to date.
```
I have no idea how to upgrade `bundler` without an overlay. `bundlerEnv` and `buildRubyGems` is a miracle to me.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.09.git.63ddf1b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/joerg/git/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36880
