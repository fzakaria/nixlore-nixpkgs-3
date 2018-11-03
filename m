From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expand nspawn unit file validation logic to allow all currently supported fields
Date: Sat, 03 Nov 2018 22:10:46 +0000
Message-ID: <49712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49712
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I tried to set `systemd.nspawn.ubuntu.execConfig.LimitNOFILE`, but as it turns out the nspawn module does a whole lot of validation (which is imho unnecessary beyond a simple sanity check) and rejects that property, even though it's supported:
[https://www.freedesktop.org/software/systemd/man/systemd.nspawn.html](https://www.freedesktop.org/software/systemd/man/systemd.nspawn.html)

###### Things done
I've added all (?) missing fields to the list of allowed ones. ~~But nspawn seems to be part of a bigger closure which a lot of packages depend on, so I can't really test this.~~ It's just a few additions to a list though .. what could go wrong?


Could this change be applied to the stable branch, too? As it is now nspawn is somewhat limited. Or is there some easy hack possible to circumvent the validation?

cc @Mic92 because you've been active around here

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49712
base-commit: 3fc7d5eb83804e10ae55b1ae9b102f88b1ea2b08
