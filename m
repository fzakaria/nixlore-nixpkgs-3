From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 17:52:37 +0000
Message-ID: <36669.c371891201@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371891201
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 sometimes the builds use more scripts; so maybe better safe than annoyed?

@shlevy We-ell, I can answer that yes, `fusermount`, `fusermount3`, `su` and `unix_chkpwd` do not use `system()`, and there is no reason to have any other SUID binaries. In general, though, Nix is a system to beat reason into bad software, assuming all software can be made completely good is a bit too optimistic — and, after all, `system()` is not that hard to use safely.

Re: kernel: will `binfmt_misc` handler on `#!` work? If yes, it is not kernel's job to support `PATH` lookup, as it is obviously a policy decision.
