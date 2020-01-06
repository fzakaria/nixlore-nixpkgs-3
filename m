From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bash_is_built_without_=E2=80=8BPGRP=5FPIPE?=
Date: Mon, 06 Jan 2020 11:50:35 +0000
Message-ID: <77055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77055
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The version of bash 4.4 built by hydra does not enable `PGRP_PIPE`. According to e.g. https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=224543 this can lead to problems.

Interestingly, just rebuilding (`nix-build '<nixpkgs>' -A bash --check`) on my machine seems to enable `PGRP_PIPE` in `/include/bash/config.h`. I'm not sure what determines `PGRP_PIPE`, but perhaps we should consider enabling it consistently.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A bash --check`

**Expected behavior**
Succeed, enabling `PGRP_PIPE` consistently

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bash
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77055
