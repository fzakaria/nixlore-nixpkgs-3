From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.ipykernel is broken on darwin
Date: Mon, 23 Dec 2019 02:00:12 +0000
Message-ID: <76197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76197
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`python37Packages.ipykernel` fails to build:
```
ipykernel/tests/test_kernel.py ...F.s....s.Fatal Python error: Aborted
<snip>
  File "/nix/store/qpwwhm07a5mdxw4vm8vgc282fgh7c0hn-python3.7-pytest-5.2.1/bin/.pytest-wrapped", line 9 in <module>
/nix/store/y8g92xjiwqhm38dimj2kci29vnyxrmm9-stdenv-darwin/setup: line 1331: 53228 Abort trap: 6           HOME=$(mktemp -d) pytest ipykernel -k "not (test_sys_path or test_sys_path_profile_dir or test_complete)"
```
https://hydra.nixos.org/build/104598457

**To Reproduce**
```
nix-build . -A python37Packages.ipykernel
```
**Additional context**
Bisecting the issue in nixpkgs gives:
90626d65d79a4a94e3dc0f7ac5b7f17731071a94 is the first bad commit

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - python37Packages.ipykernel
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76197
