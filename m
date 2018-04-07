From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: platformio needs some cleanup
Date: Sat, 07 Apr 2018 21:20:29 +0000
Message-ID: <38571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #38483, `pythonPackages.platformio` was moved in order to be able to pin the `click` version.
However, some further work is required to make the `platformio` packaging situation better:
- consider using `buildPythonApplication`
- consider using `python.withPackages`
- More like a question: For what are `python`, `pip` and `bottle` needed? Maybe add an inline comment.
- Add a version to the `chrottenv.nix` expression. This is especially important for people who install it using `nix-env -i`. This version should be taken from the platformio python package.

/cc @mogorman @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38571
