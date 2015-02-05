From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtool on darwin
Date: Thu, 05 Feb 2015 01:12:37 +0000
Message-ID: <6163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6163
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to build `crypto++` on darwin, I had to override `nativeBuildInputs` to use `binutils` instead of `libtool`. The problem, I think, is that the `libtool` dependency pulls in GNU libtool which takes different flags than Apple's `libtool`. Tweaking the definition of `libtool` in `all-packages` is tricky as it tends to run into infinite recursion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6163
