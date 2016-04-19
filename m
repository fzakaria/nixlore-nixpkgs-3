From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compilation broken since using multiple outputs
Date: Tue, 19 Apr 2016 08:44:58 +0000
Message-ID: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handling of build inputs and their propagation doesn't work well. The typical construction is that `.dev` is put into build inputs and `.out` is propagated from it; example: zlib. During cross-build this propagation doesn't work, so e.g. libpng can't see zlib.out and thus can't link. This did work just before merging closure-size (well, there all relevant zlib stuff was in a single output).

I'll try to fix this during this week.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14817
