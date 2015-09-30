From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 15:50:28 +0000
Message-ID: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this option was added in 2012, the default passed to mkOption was an empty list, which was reflected in the documentation, but the actual setting was hardcoded so that it could not be overridden.

It may be useful to add a note that if services.openssh.authorizedKeysFiles is overridden,
``` nix
users.users.<name?>.openssh.authorizedKeys
```
values may not work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10155
base-commit: ccd3e52b604730e37d06a0434ff91db57e8eb8b4
