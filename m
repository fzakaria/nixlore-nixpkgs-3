From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setBlocking on Node 0.12.2
Date: Tue, 07 Apr 2015 15:48:43 +0000
Message-ID: <7243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7243
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is a problem upstream with Node 0.12.2 or with nixpkgs..

Trying to install purescript fails during the check phase with:

```
net.js:164
        throw errnoException(err, 'setBlocking');
              ^
Error: setBlocking ENOSYS
```

The change to Node shows line 164 should be wrapped in a `process.platform === 'win32'` condition and yet this is failing on NixOS and nixpkgs on Darwin for me.

Related Node commit (lib/net.js): https://github.com/joyent/node/commit/20176a98416353d4596900793f739d5ebf4f0ee1

Using 0.12.1 correctly installs purescript.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7243
