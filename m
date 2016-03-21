From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: How to purge a packages state?
Date: Mon, 21 Mar 2016 08:20:09 +0000
Message-ID: <14099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14099
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just ran into the issue of trying to do a force reinstall of gitlab (which brings in redis). I failed to find a command that would take care of purging all the state, should I have wanted to.

What I ended up with was:

``` bash
$ rm -fR /var/lib/redis
$ rm -fR /var/gitlab
$ dropdb gitlab
$ dropuser gitlab
```

This seems far from perfect. Maybe I've just missed some documentation?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14099
