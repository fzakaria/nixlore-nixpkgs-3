From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: xdg: fix
Date: Sat, 08 Sep 2018 21:47:14 +0000
Message-ID: <46399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46399
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

How to trigger the bug this fixes:

```
users.users."user" = {
  uid = 1000;
  group = "user";
  home = "/home/user";
  packages = [ pkgs.firefoxPackages.firefox ];
};
```

###### Things done

- [X] All my systems build on top of this.

But I have no idea why and how it worked before and I didn't investigate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46399
base-commit: d2ab091dd308b99e4912b805a5eb088dd536adb9
