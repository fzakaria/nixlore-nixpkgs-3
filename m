From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating home happens before /home is mounted
Date: Fri, 20 Feb 2015 20:56:47 +0000
Message-ID: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `/home` is a separate partition, users and groups activation script would create `/home/user` before `/home` would be mounted.

I guess that `/home` is mounted via systemd and users-and-groups are an activation scripts, which leads to potential racing condition.

Is that a sign that activationScripts should be a systemd task?

cc @goodwillcoding @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6481
