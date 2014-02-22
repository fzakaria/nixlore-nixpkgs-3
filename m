From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spawning login shells fails with mutableUsers = false
Date: Sat, 22 Feb 2014 19:26:09 +0000
Message-ID: <1813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1813
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running under root I would expect to be able to run

```
# su -
#
```

And get a new login shell for root. This works fine when mutableUsers = true. However when I enable mutableUsers = false, I get something like:

```
# su -
su: Authentication failure
```

It should be noted that this isn't just affecting root -> root, it seems to affect all su login shell attempts. Logs don't seem to be terribly helpful here as they just show the attempted auth failure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1813
