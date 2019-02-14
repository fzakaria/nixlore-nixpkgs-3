From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nasm: build from source
Date: Thu, 14 Feb 2019 13:59:49 +0000
Message-ID: <55764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55764
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- nasm: build from source

  https://nasm.us is currently down. This way is also preferable, IMHO.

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
  - Updated (5285)

- On aarch64-linux:
  - Updated (4526)

- On x86_64-darwin:
  - Updated (1627)

/cc @pbogdan @ryantm from git-blame

PR is made against staging because of the mass-rebuild, but nasm is currently broken on master too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55764
base-commit: 3cf2745c3072633cde3f2f27b793152c87bc54fc
