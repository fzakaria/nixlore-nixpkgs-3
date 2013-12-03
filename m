From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Tue, 03 Dec 2013 07:12:46 +0000
Message-ID: <1302.c29688010@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-29688010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks for the log!

So we have

```
++++ basename /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perl
+++ command -v perl
++ newPath=
+ exitHandler
+ exitCode=1
```

and the relevant code snippet:

```
newPath="$(command -v "$(basename "$oldPath")")"
```

The only reason for failure I can see at this point must be that `command -v perl` had no output and exited with status != 0. I guess there is no perl in PATH _when building_ perl :-)

Ah, I see my bug. The old code had `local newPath=$(type -P $(basename $oldPath) || true)` to silence errors. Somehow I managed to remove that. Sorry.
