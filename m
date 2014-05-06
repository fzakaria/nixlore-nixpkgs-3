From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Freetype 2.5.3; please comment
Date: Tue, 06 May 2014 19:47:24 +0000
Message-ID: <2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2546
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2014-2240.  But I'm not sure I understand the implications completely.  Could @vcunat or maybe someone who commented on #2020 comment?

I removed the Infinality patch, because it looks like it hasn't been updated for 2.5.x, and I read that some of the functionality has been merged into freetype.  But I'm not sure if that means they're included in 2.5.3.

Also worrysome: I enabled `-DTT_CONFIG_OPTION_SUBPIXEL_HINTING=1` unconditionally, since it doesn't depend on Infinality any more.  But why isn't it enabled by default?  Does that use patent-encumbered stuff if the Infinality patch isn't applied?

I submitted the pull request mostly because of the CVE :-)  Tested with Firefox; I'll soon test with everything else.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2546
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
