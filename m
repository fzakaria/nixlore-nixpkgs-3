From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangStdenv doesn't seem to work
Date: Wed, 07 Dec 2016 03:43:40 +0000
Message-ID: <20963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20963
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think that clangStdenv is implemented rather naively. It seems to force compilation of stages 0-3 with clang, meaning that it tries to build glib and the kernel with clang. This barfs out.

Can it be fixed to apply set clang to be cc after building the kernel and glib?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20963
