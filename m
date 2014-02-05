From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 10:21:07 +0000
Message-ID: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When psql is started without the environment variable $PAGER set, it
tries to run "more" from $PATH (or "less", if `__CYGWIN__` was defined
during compilation). On NixOS, $PAGER is generally set to "less -R", but
when psql is run with sudo it is not set:

```
$ sudo psql postgres
psql (9.2.6)
Type "help" for help.

postgres=# \?
sh: more: command not found
postgres=#
```

One could of course run "sudo -E" or install "more" into a profile, but
I think it's better to provide a working default pager by compiling in
the full path to "less" (which is the default pager on NixOS). This is
what this commit does.

The closure size of postgresql (9.2) doesn't really change, it is 225
MiB before and after this change.

WARNING: This causes lots of rebuilding (Qt, KDE, ...). Changes like these makes me wonder whether we should have a "lots-of-rebuilding" branch that is merged periodically (every other week?), so that we can batch up these small changes that cause a lot of rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1681
base-commit: 9eaf987e623a76c915578de8fda25b21996c9b1c
