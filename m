From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot list man pages with apropos
Date: Sun, 26 Apr 2020 16:25:08 +0000
Message-ID: <86065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86065
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`apropos` is supposed to return matching man pages but it never finds any.

*TLDR:* It seems that `man` expects a `/run/current-system/sw/share/man/index.bt` file which doesn't exist.

**To Reproduce**

```
$ apropos --regex "^"
^: nothing appropriate.
```

**Expected behavior**

This should list all man pages. The same works fine on debian.

**Additional context**

Here is some debug info:

```
$ apropos --debug --regex "^"
[...]
final search path = /run/current-system/sw/share/man:/home/cassou/.nix-profile/share/man
path=/run/current-system/sw/share/man
warning: can't read the fallback whatis text database /run/current-system/sw/share/man/whatis
path=/home/cassou/.nix-profile/share/man
warning: can't read the fallback whatis text database /home/cassou/.nix-profile/share/man/whatis
^: nothing appropriate.
```

There are plenty of man pages in my system though:

```
$ ls /run/current-system/sw/share/man/
cs  da  de  fi  fr  hu  id  it  ja  ko  man1  man3  man4  man5  man7  man8  pl  pt_BR  ru  sv  tr  zh_CN  zh_TW

$ ls /run/current-system/sw/share/man/man1 | wc --lines1373
```

Some debugging in the C code reveals that `man` expects a `/run/current-system/sw/share/man/index.bt` file which doesn't exist.

**Notify maintainers**

/cc @ryantm @matthewbauer 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09.git.87aea649013 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(cassou): `""`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e"`
 - nixpkgs: `/home/cassou/Documents/projects/nixos/system`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86065
