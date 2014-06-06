From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chore: change uses of sed in scripts to ${gnused}/bin/sed
Date: Fri, 06 Jun 2014 19:26:53 +0000
Message-ID: <2853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2853
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenvNative on BSD systems have BSD sed, which is almost, but not quite, entirely unlike GNU sed. (For one, the usage of the -i flag is different). Usages of sed should probably be fixed to reference gnused explicitly if that's the one you expect. I'll open a pull request with some of the ones I've run into in the past few days.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2853
