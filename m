From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limit on max number of groups
Date: Sun, 01 Nov 2015 17:00:19 +0000
Message-ID: <10784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10784
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, it is not possible to part of more than 10 groups without causing trouble for yourself. I for one, am in 

`users wheel disk audio lp video networkmanager systemd-journal vboxusers nixbld`

and that exhausts that limit already. The relevant bit of code is in

https://github.com/NixOS/nix/blob/master/src/libstore/build.cc#L551

As suggested by @the-kenny on IRC it should be upped to 256, and maybe conditionally bumped to NGROUPS_MAX if the previous invocation fails.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10784
