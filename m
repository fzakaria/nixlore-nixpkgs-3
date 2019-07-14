From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] lib: introduce `forEach` = flip map
Date: Sun, 14 Jul 2019 10:52:46 +0000
Message-ID: <64723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64723
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib: introduce `forEach` = flip map

The main purpose is to bring attention to `flip map`, which improves
code readablity. It is useful when ad-hoc anonymous function
grows two or more lines in `map` application:

```
    map (lcfg:
        let port = lcfg.port;
            portStr = if port != defaultPort then ":${toString port}" else "";
            scheme = if cfg.enableSSL then "https" else "http";
        in "${scheme}://cfg.hostName${portStr}"
    ) (getListen cfg);
```
Compare this to `foreach`-style:
```
    forEach (getListen cfg) (lcfg:
        let port = lcfg.port;
            portStr = if port != defaultPort then ":${toString port}" else "";
            scheme = if cfg.enableSSL then "https" else "http";
        in "${scheme}://cfg.hostName${portStr}"
    );
```
(the example was taken with modifications from apache-httpd module)

This is similar to Haskell's `for` (http://hackage.haskell.org/package/base-4.12.0.0/docs/Data-Traversable.html#v:for)

Extracted and simplified from a more radical approach in https://github.com/NixOS/nixpkgs/pull/57091.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64723
base-commit: 2ca09a94be5182c8f8cc688eaded558d827312f1
