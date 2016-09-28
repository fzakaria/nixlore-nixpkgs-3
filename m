From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 14:23:06 +0000
Message-ID: <19038.c250181257@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038#issuecomment-250181257
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that looks like it. Only problem is if the kernel is booted without audit compiled in.

How about checking for the existence of the auditctl tool instead/as well? With `security.audit.enable = false` the binaries are not on the path.

``` shell
peter@mildred:~ $ type -p auditctl
auditctl not found
```
