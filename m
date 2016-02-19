From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Refactor uWSGI
Date: Fri, 19 Feb 2016 14:13:52 +0000
Message-ID: <13125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13125
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should address most problems expressed in #13060. cc @makefu for testing. One thing to notice is that I haven't resolved this problem:

> the current documentation for uwsgi is extremely slim - e.g. plugins is empty by default which results in `-- unavailable modifier requested: 0 --`.

because I don't see a way to fix that in NixOS.

This is a breaking change -- instead of `python2Packages` and `python3Packages` we now have just `pythonPackages` which gets a package set corresponding to activated uWSGI plugin (`python2` or `python3`) -- the former behavior was invalid, mixing up packages from both worlds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13125
base-commit: 360b5ab9b6ef8fd5e61b5362c9c8ad8d1a7fd976
