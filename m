From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python offlineDistutils and purity
Date: Sun, 20 Jan 2013 10:40:21 +0000
Message-ID: <271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that python packages are still downloading and installing dependencies from pypi (when not building with chroot). Perhaps I am just confused by what happened with the python-rework merge. I expected that allow_hosts = None would now be the default (to stop easy_install downloading packages), and that the --no-deps option would be used for the special cases where there are circular dependencies, via offlineDistutils.

@chaoflow do you remember the details? 

I guess we just would need to adjust the installCommand in offlineDistutils to add --no-deps, and move the distutils.cfg stuff to the generic expression where we can also add zip_safe = 0, #270.

Changing the global distutils.cfg will cause a massive rebuild so we'd need another test cycle.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271
