From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openhmd: init at 0.3.0-rc1-20181218
Date: Sun, 03 Feb 2019 20:24:46 +0000
Message-ID: <55137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55137
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

New package: a KISS library for doing VR stuff. I felt like writing an expression for it simply because it is the only one that does something VR and adheres to the KISS principle (i.e. I don't even have an HMD, made an expression purely for religious reasons :]).

# `git log`

- openhmd: init at 0.3.0-rc1-20181218

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - New (1):
    - openhmd

- On aarch64-linux: ditto
- On x86_64-darwin: ditto

# Things done

- [X] Built before rebasing on master.
- [X] Examples from the package run fine with the dummy driver.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55137
base-commit: a0e9413efff1982eb91d3ffe655717dfa94aae55
