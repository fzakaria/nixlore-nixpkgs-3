From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The setup-hook of Qt5 add unwanted dependencies to packages.
Date: Wed, 24 Jun 2015 11:28:08 +0000
Message-ID: <8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setup-hook.sh` from `qtbase` package will add qt packages
used to `propagatedBuildInputs` and `propagatedUserEnvPkgs`.
This bloat the package closure expecially when `qt5.tools` is used, which
will add qtwebkit, qtsvg, etc. 
Examples are `tiled` and `photoqt`.

@ttuegel , I think those two lines could be removed, and packages
need propagations can do it explicitly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8483
