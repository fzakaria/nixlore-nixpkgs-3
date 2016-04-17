From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider striping and omitting DWARF in Go packages
Date: Sun, 17 Apr 2016 22:08:52 +0000
Message-ID: <14791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14791
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building go packages, we might want to make it an option to pass `-ldflags="-s -w"`.

Per [the Go docs](https://golang.org/cmd/link/):

```
-s
    Omit the symbol table and debug information.
-w
    Omit the DWARF symbol table.
```

See the following for more details:
- https://golang.org/cmd/link/
- https://blog.filippo.io/shrink-your-go-binaries-with-this-one-weird-trick/
- https://news.ycombinator.com/item?id=11515612

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14791
