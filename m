From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Fri, 06 Oct 2017 19:14:43 +0000
Message-ID: <30166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30166
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~**Please don't merge yet since this is Work In Progress!**~~

This is an attempt to solve https://github.com/NixOS/nixpkgs/issues/29961 by upgrading graphite to its latest version.

One problem that remains is that graphite_web doesn't serve its static files like .css and .js. Who can help me fix that?

You can play with graphite in a virtual machine that you can start using:

```
$(nix-build nixos/tests/graphite.nix -A driver --no-out-link)/bin/nixos-run-vms
```

This will boot a virtual machine with graphite enabled. The machine will start an X server with xmonad as your window manager. Firefox is installed so that it's easy to see if graphite_web is operating correctly.

* Press Alt-Shift-Enter to open a terminal.
* Run firefox
* Open the network inspector using Ctrl-Shift-C
* Select the "Network" tab
* Open graphite_web on `http://localhost:8080` 
* Observe that all static files return 404s

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30166
base-commit: 10dcf5897c6f39c4a266055e66addd6bc0c754a1
