From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Improve ELF detection for isELF
Date: Sun, 23 Sep 2018 19:47:14 +0000
Message-ID: <47244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47244
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The isELF function only checks whether ELF is contained within the first 4 bytes of the file, which is a bit fuzzy and will also return successful if it's a text file starting with ELF, for example:

```
ELF headers
-----------

Some text here about ELF headers...
```

So instead, we're now doing a precise match on `\x7fELF`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47244
base-commit: 193d248569f2f6aa2667e9f5319328bf5a61e137
