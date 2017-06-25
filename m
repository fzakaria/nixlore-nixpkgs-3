From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: do not add user site directory to PYTHONPATH
Date: Sun, 25 Jun 2017 16:21:26 +0000
Message-ID: <26846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

By default Python adds the user site-directory to `PYTHONPATH`. We should prevent it from doing this in our applications to prevent (bugs due to) impurities.

- https://docs.python.org/3.6/library/site.html
- https://www.python.org/dev/peps/pep-0370/

```
-s     : don't add user site directory to sys.path; also PYTHONNOUSERSITE
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26846
