From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whisper: upgrade to the same version as the other graphite components
Date: Sat, 10 Dec 2016 00:23:33 +0000
Message-ID: <21032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21032
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch (based on `release-16.09`) we get the following Python exception when trying to fetch a graph in the graphite web app:

```
...
File "/nix/store/nj62jqk2xmp5c3h93pfnlqn66qj1kkvs-python-2.7.12-env/lib/python2.7/site-packages/opt/graphite/webapp/graphite/storage.py", line 335, in fetch
    return whisper.fetch(self.fs_path, startTime, endTime, now)
TypeError: fetch() takes at most 3 arguments (4 given)
```

@fpletz I also abstracted the graphite version behind a variable so this mistake won't happen again.

This probably also has to be cherry picked on `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21032
base-commit: decc84b22167391afabac27deecd9dfa6471b595
