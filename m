From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Catch Python modules build failures
Date: Mon, 18 May 2015 06:29:23 +0000
Message-ID: <7882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7882
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should catch Python modules build failures and fail the build, not allowing "renamed" modules like `_sqlite3_failed.so`:

```
*** WARNING: renaming "_sqlite3" since importing it failed: build/lib.linux-x86_64-2.7/_sqlite3.so: undefined symbol: PyUnicodeUCS2_AsUTF8String
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7882
