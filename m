From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyqt4 and pyqt5 do not build
Date: Sat, 03 Sep 2016 11:29:18 +0000
Message-ID: <18250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
$ nix-build -A pythonPackages.pyqt4 
...
patching script interpreter paths in /nix/store/09lxdjqjf1hl4qa77mk0y938ya55vb6k-python2.7-PyQt-x11-gpl-4.11.3
/nix/store/09lxdjqjf1hl4qa77mk0y938ya55vb6k-python2.7-PyQt-x11-gpl-4.11.3/bin/.pyuic4-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46/bin/sh"
/nix/store/4zq1535pa85wkaxlxdrp751jhznlw8ki-stdenv/setup: line 781: /nix/store/09lxdjqjf1hl4qa77mk0y938ya55vb6k-python2.7-PyQt-x11-gpl-4.11.3/nix-support/propagated-native-build-inputs: Permission denied
note: keeping build directory ‘/tmp/nix-build-python2.7-PyQt-x11-gpl-4.11.3.drv-0’
builder for ‘/nix/store/406x8b0d8y0mgs0mryah5h1gll2gz3w6-python2.7-PyQt-x11-gpl-4.11.3.drv’ failed with exit code 1
error: build of ‘/nix/store/406x8b0d8y0mgs0mryah5h1gll2gz3w6-python2.7-PyQt-x11-gpl-4.11.3.drv’ failed
```

Happens on both 16.09 and unstable. It might be due to my change in https://github.com/NixOS/nixpkgs/pull/18143/commits/4f6b6f14726296c1d402f187db995031bccd791f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18250
