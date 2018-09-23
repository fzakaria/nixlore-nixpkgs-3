From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Sun, 23 Sep 2018 18:58:59 +0000
Message-ID: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#1248 and #36261. This is an alternative simpler implementation of #36261.

Since `networking.hosts` is properly typed all of that magic `/etc/hosts` generator does on `master` can be dropped. People that disagree with the value of `networking.hosts` can simply `mkForce`.

###### Things done

- [X] It evaluates.
- [ ] Tested all my configs to boot.

Do not merge before 2018-09-30.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47241
base-commit: 889c72032f8595fcd7542c6032c208f6b8033db6
