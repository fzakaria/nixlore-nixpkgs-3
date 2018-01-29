From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compile kernel with retpoline GCC support
Date: Mon, 29 Jan 2018 12:28:57 +0000
Message-ID: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retpoline is a spectre v2 mitigation technique. GCC 7.3.0 was released last week with support for that. The kernel being the most vulnerable and privileged part should be compiled with retpoline support.

Requirements:
* CONFIG_RETPOLINE enabled (it's the default)
* A compiler that supports -mindirect-branch=thunk-extern, see
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git/commit/?h=v4.14.15&id=3a72bd4b60da338e66922e4f9eded174b3ad147d

Switching kernel compilation to GCC 7 should get us there. At the moment we use gcc 6.4.0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34383
