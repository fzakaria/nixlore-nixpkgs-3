From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld-wrapper incurs 10 second overhead per link for large projects
Date: Mon, 24 Jul 2017 12:46:08 +0000
Message-ID: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In #26974 a performance regression of `cc-wrapper` was fixed that created a ~3 minute overhead (100% CPU time spent in `bash`) because a `.rsp` file parser was implemented in bash.

I [noticed](https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-317405630) that even after this fix, there is still a significant overhead per link, namely 10 seconds (again 100% CPU time spent in bash).

I suspect that it's quadratic appends again.

(Also poses the question if bash is the right language for _anything_ that has a loop in it -- you just can't get it right reliably.)

CC @ryantrinkle @domenkozar @cleverca22 @Ericson2314 

### Steps to reproduce

I witness this on commit aad2a21; don't have a minimal repro right now, but building https://github.com/input-output-hk/cardano-sl is one way to observe it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27609
