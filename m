From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: e1000e doesn't build for kernels newer than 3.14.58
Date: Thu, 21 Jan 2016 03:23:04 +0000
Message-ID: <12515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12515
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following derivations available for the e1000e module:

```
# nix-env -qa e1000e
e1000e-2.5.4-3.10.88
e1000e-2.5.4-3.12.47
e1000e-2.5.4-3.14.58
e1000e-2.5.4-3.18.25
e1000e-2.5.4-4.1.12
e1000e-2.5.4-4.2-rc5
e1000e-2.5.4-4.2.5
e1000e-2.5.4-4.3.2
e1000e-2.5.4-4.3.2
```

Doing `nix-env -i e1000e-2.5.4-3.14.58` will work. And it will work for the following:

```
e1000e-2.5.4-3.10.88
e1000e-2.5.4-3.12.47
```

However doing the same thing on any of

```
e1000e-2.5.4-3.18.25
e1000e-2.5.4-4.1.12
e1000e-2.5.4-4.2-rc5
e1000e-2.5.4-4.2.5
e1000e-2.5.4-4.3.2
e1000e-2.5.4-4.3.2
```

Will result in a build error. Here is my output:

```
[root@nixlive:~/nixpkgs]# nix-env -i e1000e-2.5.4-3.18.25
replacing old ‘e1000e-2.5.4-3.14.58’
installing ‘e1000e-2.5.4-3.18.25’
these derivations will be built:
  /nix/store/9q0k58wjkw7glc00x3psqkvn8df81b46-e1000e-2.5.4-3.18.25.drv
building path(s) ‘/nix/store/fdzz044ppv2wkfgwman1sn28g7akw2h1-e1000e-2.5.4-3.18.25’
unpacking sources
unpacking source archive /nix/store/q0fi3va8iwh61b1pwg48q69qlkpk8w19-e1000e-2.5.4.tar.gz
source root is e1000e-2.5.4
patching sources
configuring
building
make flags: SHELL=/nix/store/fz5cv1c7jm8wf0hllp51izk0didjyvaq-bash-4.3-p42/bin/bash BUILD_KERNEL=3.18.25   
Makefile:117: *** Linux kernel source not configured - missing autoconf.h.  Stop.
builder for ‘/nix/store/9q0k58wjkw7glc00x3psqkvn8df81b46-e1000e-2.5.4-3.18.25.drv’ failed with exit code 2
error: build of ‘/nix/store/9q0k58wjkw7glc00x3psqkvn8df81b46-e1000e-2.5.4-3.18.25.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12515
