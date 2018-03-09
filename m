From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 17:23:43 +0000
Message-ID: <36669.c371881416@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371881416
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c `system` and `popen` are already in the "don't use in setuid binaries" list IMO :smile: .

By the way, I consider `/usr/bin/env` simply a userspace patch for the kernel, which should obviously support PATH lookup in shebangs. IMO the proper end-goal, without modifying the kernel, would be sandboxes with no `/bin` or `/usr`, but NixOS having statically linked `/usr/bin/env` that a) verifies it was called from a shebang script and b) simply calls `execvp`
