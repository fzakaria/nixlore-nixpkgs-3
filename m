From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some user services have undeclared dependencies on X
Date: Sat, 11 Feb 2017 15:54:31 +0000
Message-ID: <22670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22670
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Redshift user service needs X to be running before it can start. Currently it works because it simply fails repeatedly, and usually the delay between restarts is enough that after a while X happens to have started.

Probably the right thing to do is to depend on the new `graphical-session` user target in systemd 232.

This also affects the arbtt service, and perhaps others.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22670
