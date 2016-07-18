From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: question: How to specify fileSystems.X where X = an element of a list
Date: Mon, 18 Jul 2016 22:24:33 +0000
Message-ID: <17088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17088
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fileSystems is partly defined in `hardware-configuration.nix`. Under the assumption that I don't want to modify system generated files, it seems impossible to fill fileSystems like the following:
```
fileSystems."a" = <whatever>;
fileSystems."b" = <whatever>;
```
by writing a single expression which takes as input a list ["a" "b"], some fold or map function and a single textual reference to fileSystems.

This probably is not impossible, but it seems non-obvious.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17088
