From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Sat, 23 Jan 2016 19:19:43 +0000
Message-ID: <12551.c174213812@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-174213812
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
robin@graffel [07:18:10] [~/dev/nixpkgs] [version-add *]
-> % gpg --list-keys robin.gloster@mayflower.de
gpg: NOTE: THIS IS A DEVELOPMENT VERSION!
gpg: It is only intended for test purposes and should NOT be
gpg: used in a production environment or with production keys!
pub   rsa4096/6E5C5807 2014-06-25 [expires: 2016-06-15]
uid         [ unknown] Robin Gloster <robin.gloster@mayflower.de>
sub   rsa4096/D3EDEC58 2015-06-16 [expires: 2016-06-15]

robin@graffel [07:18:48] [~/dev/nixpkgs] [version-add *]
-> % gpg2 --list-keys robin.gloster@mayflower.de
gpg: NOTE: THIS IS A DEVELOPMENT VERSION!
gpg: It is only intended for test purposes and should NOT be
gpg: used in a production environment or with production keys!
pub   rsa4096/6E5C5807 2014-06-25 [expires: 2016-06-15]
uid         [ unknown] Robin Gloster <robin.gloster@mayflower.de>
sub   rsa4096/D3EDEC58 2015-06-16 [expires: 2016-06-15]

robin@graffel [07:18:55] [~/dev/nixpkgs] [version-add *]
-> % ll `which gpg`
lrwxrwxrwx 1 root nixbld 66 Jan  1  1970 /home/robin/.nix-profile/bin/gpg -> /nix/store/s4xypm6d6gy55q9d043046wykfg7p3bk-gnupg1compat-0/bin/gpg

robin@graffel [07:19:21] [~/dev/nixpkgs] [version-add *]
-> % ll `which gpg2`
lrwxrwxrwx 1 root nixbld 64 Jan  1  1970 /home/robin/.nix-profile/bin/gpg2 -> /nix/store/zax54cybcsxv4kyrjqfvnq5ards63jsn-gnupg-2.1.9/bin/gpg2
```
