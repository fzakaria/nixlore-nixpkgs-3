From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cygwin: missing x86_64-cygwin in sbcl prevents any action
Date: Tue, 08 Nov 2016 15:12:50 +0000
Message-ID: <20254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20254
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
x86_64-cygwin is not an option in the file pkgs/development/compilers/sbcl/bootstrap.nix

Because of this, the evaluation fails and Is not possible to install anything.

I bypassed this just by putting 
    x86_64-cygwin = armv7l-linux;

Since I was NOT trying to install sbcl, it was not a problem. Windows binary are however available here http://www.sbcl.org/platform-table.html , so I think it can just be fixed adding an entry for cygwin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20254
