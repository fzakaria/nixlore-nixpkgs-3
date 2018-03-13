From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS Generic Builder
Date: Tue, 13 Mar 2018 01:46:41 +0000
Message-ID: <36892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36892
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/74d922638ba2f6a86b6aeb5d6ea15bdf45f5d333/pkgs/development/haskell-modules/generic-builder.nix#L344

This gives
```
#!/nix/store/mc926fgf6swhwvkdrx66gdhb5wz34qvd-nodejs-slim-6.12.3/bin/node var h$currentThread = null;
```
on my machine when
```
#!/nix/store/mc926fgf6swhwvkdrx66gdhb5wz34qvd-nodejs-slim-6.12.3/bin/node 
var h$currentThread = null;
```
is expected.

This actually used to be `printLines`, but was changed. Check blame.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36892
