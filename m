From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 18 May 2021 15:00:15 +0000
Message-ID: <85073.c843246266@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-843246266
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after setting

```
systemd.services.mount-pstore.enable = false
```
and deploying, and then setting it back to `true` (and deploying) I cannot reproduce this anymore.

A couple of things I noticed:

1. The permissions of the existing `/sys/fs/pstore` mount were different from the permissions of the same mount after deploying from this PR's commit. The original permissions were: `drwxr-xr-x`, while the new permissions are `drwxr-x---`.
2. The result of the command I ran above to show dependents of `mount-pstore.service` is different upon deploying from this commit:
```
❯ sudo systemctl list-dependencies --reverse mount-pstore.service
mount-pstore.service
● └─systemd-pstore.service
```
