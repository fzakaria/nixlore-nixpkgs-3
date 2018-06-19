From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: Log stage-{1,2} output to secondary consoles
Date: Tue, 19 Jun 2018 17:48:57 +0000
Message-ID: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if you pass multiple consoles to the kernel (e.g.`console=ttyS0 console=tty0`) you only get stage-1 and stage-2 output on the primary console (the last one specified on the command line). This change redirects them to the secondary consoles as well.

systemd's output is still only on the primary console. Need to look into that next.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42255
base-commit: d2c633f55dc0ebb1186ff8e391ab1b82c3df3433
