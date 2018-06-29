From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchFromGitHub: make owner and repo accessible
Date: Fri, 29 Jun 2018 14:04:18 +0000
Message-ID: <42771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42771
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to be able to get the `repo` and `owner` attrs of a `fetchFromGitHub` derivation so that I can add changelog information to nixpkgs-update's pull requests.

I renamed `passthruArgs` because I thought this is a confusing name given we have a `passthru` concept already, and added `owner`, `repo`, and `rev` to the passthru attrs for the `fetchzip` and `fetchgit` derivations. I also removed "inherit rev" from the attrset, since it seems to be covered by the passthru attrs.

I'm not that familiar with this kind of nix editing and this is an important derivation, so please check my work!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42771
base-commit: 4f3ba3b1f891c391f3a293564fe62a812b48766d
