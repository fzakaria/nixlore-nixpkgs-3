From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualboxGuestAdditions: install mount helper as regular executable
Date: Fri, 09 Jun 2017 10:43:41 +0000
Message-ID: <26486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26486
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the vboxsf mount helper with the set-user-id bit set results in "operation not permitted", as creating s*id files is now disallowed.  See e.g., https://hydra.nixos.org/build/54069060

If this is okay, I'll pick to release as well, seems like this issue is blocking the tested job.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26486
base-commit: 7badb92629191ea9d67ca855aa477d88272aeca9
