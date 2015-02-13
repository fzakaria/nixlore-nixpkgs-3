From: "hvdijk" <hvdijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1-init: fix PID 1 shell
Date: Fri, 13 Feb 2015 10:25:55 +0000
Message-ID: <6327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6327
X-GitHub-Login: hvdijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PID 1 shell is executed as the last command in a sh invocation. Some
shells implicitly use exec for that, but the current busybox ash does not,
so the shell gets a wrong PID. Spell out the exec.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6327
base-commit: 92f3ec3ba5761d00138a439787948c7a17935c3c
