From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 22 Apr 2016 15:27:34 +0000
Message-ID: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using this option, please modify the dovecot package by means of an override. For example:

```
  nixpkgs.config.packageOverrides = super: {
    dovecot = super.dovecot.override { withPgSQL = true; };
  };
```

Closes https://github.com/NixOS/nixpkgs/issues/14097.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14898
base-commit: 4e7e1a8fb692db34e83c0b403e3ed0316ef4f602
