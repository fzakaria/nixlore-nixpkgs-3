From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add cleanupCmds option to pkgs.myEnvFun
Date: Sat, 13 Apr 2013 17:13:32 +0000
Message-ID: <464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows the user to specify commands to run when the shell
exits. This can be used to cleanup operations done in `extraCmds'.

Please notice that the 'trap' approach required me to remove the `exec' in front of @shell@ in loadenv.sh. I don't think this is a problem, but it might be for special use cases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464
base-commit: 50f3625f7024b6115c531ea8a9b850ceeb6e4220
