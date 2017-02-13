From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closure size: weechat
Date: Mon, 13 Feb 2017 16:11:58 +0000
Message-ID: <22746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22746
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Closure for weechat's default configuration is ~470MB.

Key factors:
 - Dependency chain `weechat → guile → libtool → gcc`. I'm not 100% sure about this one, but surely one of those links isn't necessary? Guile does not depend on libtool on debian, so I suspect that that's the incorrect link.
 - Dependency on language interpreters in general — the current standard configuration pulls in guile, ruby, python, perl and tcl, and some of these account for about 50MB each (not counting their own dependencies). The only references to these interpreters are in shared libraries dedicated to them (except Python, where the wrapper script also sets some env variables), so I think it would make sense to split the weechat derivation, allowing configurations that use significantly less space while still allowing reliance on binary caches (which disabling the appropriate interpreters at build time does not). Any thoughts on the complexity/space and time trade-off? 


Version 16.09.1650.d2cd8a0 (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22746
