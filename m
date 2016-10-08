From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping module: fix missing js, broken alerts
Date: Sat, 08 Oct 2016 20:56:06 +0000
Message-ID: <19367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19367
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Address bugs for missing cropper JS scripts so that detailed zooms on graphs, alert configuration, and static html generation work properly. 
Additionally, fping requires setuid root and set the defaults to provide that.
Add a config statement that allows you to supply a full config rather than breaking the configuration into pieces if you have a previous config and just want to supply it.

This should fix problems reported by @kvz 
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The initial commit accidentally left in some commented code and if you were
using alerts, they simply didn't work.

Smokeping also includes some JS code for the webui allowing you to zoom into
graphs and it was not passed into the homedir. Additionally, generate
static html pages for other webservers to serve the cache directory.

Add additional options to specify sendmail path or mailhost and verify that both
are not set.

Add one extra config hook that allows you to bypass all of the invidual config
stanzas and just hand it a string.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19367
base-commit: 0d59fc1169654fa1f77e17ad73099895af7bba4d
