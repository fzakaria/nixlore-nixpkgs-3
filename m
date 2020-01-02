From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soapysdr: Python binding cannot be used
Date: Thu, 02 Jan 2020 02:58:35 +0000
Message-ID: <76808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76808
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The soapysdr package contains a Python binding, but it is not possible to use it normally (e.g. via ``nix-shell -p soapysdr`` or ``python3.withPackages(ps: [ps.soapysdr])``) because it is not registered as a Python package in nixpkgs.

I am not sure what is the proper way of handling this case, since soapysdr is both a regular library and a Python package, and nixpkgs makes a distinction between the two. A workaround is to add ``${pkgs.soapysdr}/lib/python3.7/site-packages`` to ``PYTHONPATH``.

Cc @markuskowa @bennofs @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76808
