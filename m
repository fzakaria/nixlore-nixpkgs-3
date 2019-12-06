From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-tools test fails to run nix image
Date: Fri, 06 Dec 2019 06:43:21 +0000
Message-ID: <75081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75081
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The docker-tools test is broken. 

**To Reproduce**
Steps to reproduce the behavior:

```bash
$ nix-build nixos/tests/docker-tools.nix
# ...
error: command `docker run --rm nix nix-store -qR /nix/store/xiqgdw8s05szign92b7q3mc1yvnkz8gx-nix-2.3.1' did not succeed (exit code 1)
```

The command before (loading the image) worked well but the failing command has no output. With my limited knowledge about docker i was not able to find out, why.

Maintainer information:

`nixos/tests/docker-tools.nix`

/cc @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75081
