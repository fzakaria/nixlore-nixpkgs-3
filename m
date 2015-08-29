From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expect: fix Darwin linkage
Date: Sat, 29 Aug 2015 19:25:24 +0000
Message-ID: <9534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9534
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`expect`'s build system doesn't seem to provide the proper linker flags
for the expect programs to be able to find `libexpect` on Darwin. (Stuff
like this should really just use `libtool`. *sigh*). Setting
`DYLD_LIBRARY_PATH` is an inelegant hack, but it gets the job done
without risking affecting other platforms.

cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9534
base-commit: 32dca6d3b2c2cbf7789852d5f557f6b753a83d85
