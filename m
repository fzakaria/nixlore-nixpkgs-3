From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python bindings should be in a separate output
Date: Fri, 18 Nov 2016 09:15:36 +0000
Message-ID: <20516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20516
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many libraries come with Python bindings. These are typically built with the default Python interpreter. As we're [switching to Python 3](https://github.com/NixOS/nixpkgs/issues/18185), this is causing some issues, since many cannot be built with Python 3.

What we need to do is:
- put Python bindings in a separate output, `py`.
- refer to these bindings from `python-packages.nix`.

Then, when a package requires those Python bindings, you would include `pythonXXPackages.thebindings`, and preferably with `python.withPackages`.

See for example #20251.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20516
