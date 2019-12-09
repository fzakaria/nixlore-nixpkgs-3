From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 18:38:39 +0000
Message-ID: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- Revert "Merge pull request #73251 from worldofpeace/remove-slim"

  This reverts commit 4583e293fd5f4df1246b658d802a1b519bc05cd8,
  reversing changes made to d6fa5402bb7d35a7e7d0574d61a271c7e88ce079.

  The fact that SLIM is not officially actively maintained is not a good
  reason to remove it. It works, and, in some instances, like automatic
  logins, it is the only thing that actually works. See
  https://github.com/NixOS/nixpkgs/pull/46396 and
  https://github.com/NixOS/nixpkgs/pull/30890#issuecomment-419670755.

- slim: switch to slim-ng

  ... which is a fork maintained by me.

- nixos/slim: save some closure space by using the default theme when using autologin

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# Things done

- [X] Normal login works.
- [X] Autologin works.
- [X] Special commands work.

(Tested by applying this patchset on top of NixOS 19.09, and then testing the resulting buiild on a real hardware.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75389
base-commit: 9a0e92512c8aa27828447bad1d8c13f4979dff0c
