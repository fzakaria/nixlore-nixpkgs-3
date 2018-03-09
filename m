From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 17:16:56 +0000
Message-ID: <36669.c371879517@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371879517
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, killing `/bin/sh` is also a cat-and-mouse, at some point we will find some programming languages have standard library assuming existence of both `/bin/sh` and `/usr/bin/env`…

Should we put `patchShebangs` over source into default unpack phase? I am not sure what is a proper fix for `system()` given setuid binaries (and relative ease of proper escaping, so a setuid binary using `system()` might not be completely broken yet).
