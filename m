From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metrics.nix: add nix-env.qaCountDrv metric
Date: Fri, 22 Feb 2019 17:00:10 +0000
Message-ID: <56201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56201
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- metrics.nix: add nix-env.qaCountDrv metric

  Before ae16dd1a15dfbe29c6a1de61c4cc23e2cd6487f0 `nix-env.qaCount` and
  `nix-env.qaCountDrv` were equivalent, after that change that is no longer
  the case so this needs a separate metric now.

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

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

/cc @matthewbauer @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56201
base-commit: bde995ca50145b1144d13aa69a002b6032a46afa
