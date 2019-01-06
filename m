From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-instaweb is broken
Date: Sun, 06 Jan 2019 10:28:45 +0000
Message-ID: <53491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53491
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`git instaweb` start a webserver that is mean to serve `gitweb` for the current repo. In order to do this, it generates an httpd config with

```
server.document-root = "/nix/store/ailxcwnv97mjr2vmfv4jbc487w0qy1vn-git-2.19.2/share/gitweb"
```

But the expression for `git` moves `gitweb` to a separate output.

### Steps to reproduce

Run `git instaweb` in any repo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53491
