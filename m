From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: Fixed tab completion with sudo
Date: Tue, 20 May 2014 13:47:29 +0000
Message-ID: <2705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2705
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When hitting tab on a sudo command in fish, I get the following error message:

```
set: Warning: path component /sbin may not be valid in PATH.
set: No such file or directory
set: Warning: path component /usr/sbin may not be valid in PATH.
set: No such file or directory
```

This is because we don't have /sbin and /usr/sbin. I replaced them with more suitable values.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2705
base-commit: 57eaced234574a70eefb7b802305c9c7c4da094b
