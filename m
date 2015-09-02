From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxPython always uses Python 2.7
Date: Wed, 02 Sep 2015 15:58:13 +0000
Message-ID: <9610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9610
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thus `python34Packages.wxPython` actually uses 2.7 rather than 3.4:

```
$ nix-store -qR $(nix-instantiate -A python34Packages.wxPython) | grep python-
/nix/store/xrig1svcrisl7fj2wikaw42ixdg93lsb-python-2.7.10.drv
```

(Noticed by accident, I don't actually need wxPython.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9610
