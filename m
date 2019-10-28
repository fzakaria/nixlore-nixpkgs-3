From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: Python.d plugins are all broken
Date: Mon, 28 Oct 2019 12:54:14 +0000
Message-ID: <72163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72163
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's impossible to load any Python.d plugin due to the header of those scripts which uses `which` to find a path to python or python2 or python3, it throws a `which: command not found` in the error.log.

**To Reproduce**
Steps to reproduce the behavior:
1. Install netdata, enable Python plugins.
2. Set an error log.
3. Run. Look at the error log and look at the web interface, no Python.d plugins and the above-mentioned error.

**Expected behavior**
Netdata should run Python.d plugins fine.

**Additional context**

It seems like previous issues like this already existed, I suppose this behavior was introduced during an unproperly tested upgrade of the package. I don't know how to rollback nixpkgs easily so I cannot bisect to find the root cause.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.7-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - channels(raito): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: netdata
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72163
