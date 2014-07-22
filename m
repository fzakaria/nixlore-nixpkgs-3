From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Private Per User Journals in `/var/log` have the wrong owners/permissions
Date: Tue, 22 Jul 2014 08:15:03 +0000
Message-ID: <3341.c49710441@nixpkgs.nixlore.dev>
In-Reply-To: <3341@nixpkgs.nixlore.dev>
References: <3341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3341#issuecomment-49710441
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are supposed to be owned by root. But they should have an ACL making them readable to the user, e.g.:

```
$ getfacl /var/log/journal/06536cb1b0ca6684e8c7f13900000004/user-1000.journal
...
user:eelco:r--
```
