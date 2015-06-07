From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: make a python package
Date: Sun, 07 Jun 2015 18:48:10 +0000
Message-ID: <8209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8209
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows youtube-dl to support all versions of python, and be built
correctly even when the python version is overridden by the user.

An alias to youtube-dl has been added which points to the default python
version's youtube-dl.

Also, ffmpeg has been made into an optional dependency. If ffmpeg is set
to 'null' then it will not be built and there will be no wrapper for it
either. An extra package, youtube-dl-light, is the same as youtube-dl
but without the ffmpeg dependency.

---

So that's the commit message. There's some reasoning behind this as well. When building the package using the Makefile, `$(PYTHON)` is not always used. Yes, we could patch the Makefile to use `$(PYTHON)` correctly, but I think that is the wrong solution for a python package. Changing this also makes the makeFlagsArray unneeded. On another note, when the package is created using the Makefile I don't think that `youtube-dl` is detected as needing an interpreter change, so it simply uses `#!/usr/bin/env python`, which is not what we want.

Looking at the pandoc dependency, I think that if we're building the python package this way, and not using the Makefile, that pandoc is not needed at all, and can be removed from the package altogether.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8209
base-commit: 502a19b2b47418393ff00c38622285207884d460
