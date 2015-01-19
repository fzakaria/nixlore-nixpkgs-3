From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 17:41:32 +0000
Message-ID: <5848.c70532595@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70532595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman right, I've just corrected the code of this PR. Thanks!

just FYI on `Type=oneshot`, based on http://www.freedesktop.org/software/systemd/man/systemd.service.html

```
Behavior of oneshot is similar to simple; however, it is expected that the process has to exit before systemd starts follow-up units. RemainAfterExit= is particularly useful for this type of service. This is the implied default if neither Type= or ExecStart= are specified.

...

When Type is not oneshot, only one command may and must be given. When Type=oneshot is used, zero or more commands may be specified.
```
