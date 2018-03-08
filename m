From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] user/group assertion to not exceed the 32/16 character limit
Date: Thu, 08 Mar 2018 19:54:33 +0000
Message-ID: <36556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36556
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With the previous implementation one can add a `user` or `group` which _is_ created by Nix but then fails to execute programs from `systemd`.

`man useradd` says: `Usernames may only be up to 32 characters long.`

The actual implementation says it is only 31 chars: https://github.com/systemd/systemd/blob/586fb20fd192d9f9cd2a850f50f67ccd797b6931/src/basic/user-util.c#L624

`man groupadd` says: `Groupnames may only be up to 16 characters long.`

So this simple `apply` check makes the user aware of this!

See also: https://github.com/nixcloud/nixcloud-webservices/issues/15

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36556
base-commit: 3476508443d583a30a0bb1aa6539717820943a04
