From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Include mkDerivation arguments in the result as a debugging tool
Date: Sun, 09 Nov 2014 12:36:14 +0000
Message-ID: <4910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4910
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a trivial easy-mergeable no-rebuild change, so I am using a pull request for a brief discussion.

I think it would be a useful debugging tool; and every bit helps. It would help me many times — a bit a time. I checked: there is no hash change.

A possible regression is a slight slowdown of evaluation, but note that the same mkDerivation does a lot of work anyway. Optional inclusion would probably make things only slower. It can be made a stdenv adaptor, but then noone will find it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4910
base-commit: 45387d71432c8fb4122f83fd9c40cf00f0408fd6
