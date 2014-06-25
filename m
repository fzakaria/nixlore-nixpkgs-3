From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] named nixos tests
Date: Wed, 25 Jun 2014 11:01:52 +0000
Message-ID: <3078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3078
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Give nixos tests names:

```
/nix/store/wqvdm02yvvng2mdxvhk1l98149pkynix-vm-test-run-virtualenv-python2.7
```

This shows among others at the top of log files and in the target of the result links created by nix-build. Especially useful when building multiple tests with one nix-build run and examining log files later:

```
nix-build tests/installer.nix
...
firefox result*/log.html
```

Tests that do not define a name will show up as unnamed:

```
/nix/store/aanbj2x1c4giprj5nsrq84r2c5ka3sx0-vm-test-run-unnamed
```

If you like this I would name all existing nixos tests and include with this pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3078
base-commit: f56567ce74d93e7c23d3b42b91feedd6f86f70e8
