From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update mailman to version 3.2.2
Date: Fri, 23 Aug 2019 20:23:07 +0000
Message-ID: <67366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67366
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:

- [x] Move the packages currently defined locally into the proper `python-modules.nix` file.

- [x] Figure out how to make `mailman start` succeed for unwrapped python modules. We can ...

    1. create a `python.withPackages` environment that contains the mailman library to obtain a python interpreter that can just execute `runner` and `master`.

    2. patch `mailman` to execute those programs as shell scripts rather than assuming they are written in Python to let our generated wrapper scripts succeed.

    3. offload the whole problem to a NixOS module that provides a working `mailman` command in $PATH. We'll need a NixOS module anyway, so this is kinda attractive.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67366
base-commit: 741163efdb1772ed9018231cdf3b12cc5da63112
