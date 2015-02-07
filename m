From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Sat, 07 Feb 2015 16:49:57 +0000
Message-ID: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are errors evaluating the NixOS manual on ARM because certain services provide default option values which depend on expressions that fail to evaluate with assertion errors, due to not being supported on ARM.

Some examples: `services.jenkins.packages`, `services.tomcat.jdk` (contain `pkgs.jdk`), and `hardware.sane.configDir`.

Note: here I used the undocumented `builtins.tryEval`. Additionally, I used `builtins.deepSeq` to deeply evaluate an expression, else `tryEval` would not catch the assertion errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6218
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
