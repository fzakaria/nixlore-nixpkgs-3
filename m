From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] BOSSA: Try to fix a nondeterministic build failure.
Date: Thu, 25 Sep 2014 20:55:51 +0000
Message-ID: <4275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4275
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a Make rule to generate .cpp from .asm but the .cpp is included
in the source. Presumably the timestamps of these two files in the tmp
dir are different when Hydra is building, but not on my system. This
causes Make to try to rebuild .cpp, but the tools needed for that are missing.

EDIT link to build failure: http://hydra.nixos.org/build/14705747/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4275
base-commit: e2d06c45b4586203a1838098460ec0a5781c8cf8
