From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lollypop broken with `Namespace Gtk not available`
Date: Tue, 17 Dec 2019 23:18:06 +0000
Message-ID: <75844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75844
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`lollypop` won't launch reporting:
```
❯ lollypop
Traceback (most recent call last):
  File "/nix/store/jmg9wvq7jh4b51flfp3516cb90k9h7pj-lollypop-1.2.16/bin/.lollypop-wrapped", line 21, in <module>
    gi.require_version("Gtk", "3.0")
  File "/nix/store/ag0a9z6y785kbzyss0982j26wlx2xank-python3.7-pygobject-3.32.1/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
**To Reproduce**
Steps to reproduce the behavior:
1. `cd nixpkgs`
2. `nix-build . -A lollypop`
3. `./result/bin/lollypop`

**Expected behavior**
For lollypop to run, like it did before

**Metadata**
```
❯ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.3, NixOS, 20.03pre205624.8636580d6f4 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre205624.8636580d6f4"`
 - channels(bemeurer): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lollypop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75844
