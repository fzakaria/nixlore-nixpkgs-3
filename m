From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove runtime dependency on gcc from ghc
Date: Mon, 11 Feb 2013 16:36:45 +0000
Message-ID: <311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, ghc depends on gcc at runtime due to `lib/ghc-${version}/settings` hard-coding the path to gcc in the "C compiler command" setting. From my understanding (which is very limited, so @peti or @kosmikus's input would be nice here), that setting is only used when compiling with -f-via-C, which our ghc doesn't even support as it's not built in unregistered mode. Also, it's not clear that replacing that full path with just "gcc" (and having ghc use the gcc in PATH) would be problematic. Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311
