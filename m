From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-cryptography is failing to build
Date: Sat, 15 Aug 2015 11:47:13 +0000
Message-ID: <9261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9261
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/eval/1214570?filter=cryptography&compare=1214551&full= suggests that it's an across-the board failure, and the specific issue appears to be a missing dependency:

```
Searching for py>=1.4.29

Note: Bypassing https://pypi.python.org/simple/py/ (disallowed host; see http://bit.ly/1dg9ijs for details).

Couldn't retrieve index page for 'py'
Scanning index of all packages (this may take a while)

Note: Bypassing https://pypi.python.org/simple/ (disallowed host; see http://bit.ly/1dg9ijs for details).

No local packages or download links found for py>=1.4.29
error: Could not find suitable distribution for Requirement.parse('py>=1.4.29')
builder for ‘/nix/store/fv88n1xjn6lpmj24hsxbwj0vdp4gbnhp-python3.4-cryptography-0.6.1.drv’ failed with exit code 1
```

@domenkozar last time this package broke you seemed to know what was going on...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9261
