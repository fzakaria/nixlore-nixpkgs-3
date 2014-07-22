From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Private Per User Journals in `/var/log` have the wrong owners/permissions
Date: Tue, 22 Jul 2014 09:27:50 +0000
Message-ID: <3341.c49716623@nixpkgs.nixlore.dev>
In-Reply-To: <3341@nixpkgs.nixlore.dev>
References: <3341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3341#issuecomment-49716623
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default they are owned by root, and their ACLs show root too. I am using ZFS:

```
$ getfacl user-1000.journal
# file: user-1000.journal
# owner: root
# group: root
user::rw-
group::r--
other::---
```

Once I chown, it ends up working.
