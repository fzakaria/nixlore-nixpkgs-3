From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building `libreoffice` with `gdb` in `buildInputs` could be useful
Date: Thu, 08 Sep 2016 12:04:06 +0000
Message-ID: <18431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18431
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreOffice build process seems to support using `gdb` to report failures. Currently `gdb` is an argument to the expression (just because there is no harm in it), but it is not used by default. In case of a failure that means one more LibreOffice rebuild than necessary.

I propose either adding `gdb` as a build input or at least adding it to `$PATH` in `preBuild`. I think the second option should not make `gdb` included in the closure (and I hope even the first approach would be fine). Of course, it is an extra build dependency.

Are there any arguments against such a change? Is anyone against adding such a build dependency?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18431
