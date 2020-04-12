From: "shuhaowu" <shuhaowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Sun, 12 Apr 2020 02:18:11 +0000
Message-ID: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046
X-GitHub-Login: shuhaowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you construct a nix-shell with matplotlib in its default setting (`enableTk = true; enableQt = false;`) with another app that depends on Qt, matplotlib will try to use the Qt backend unless `matplotlib.use("TkAgg")` is called at the beginning of the Python code that you write.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a nix shell with a PySide2 app with matplotlib
2. `import matplotlib.pyplot as plt; plt.figure()`
3. Observe crash: 
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem
```

**Expected behavior**
Matplotlib should use the TK backend.

**Workaround**
Add 
```
import matplotlib
matplotlib.use("TkAgg")
```
to the top of the python script using matplotlib.

**Metadata**
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info
copying path '/nix/store/8pkkw458w4q00gp9yrcg95mxc72nzd85-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-91-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixpkgs-20.09pre217526.9b3515eb95d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85046
