From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: Include all 3 GOROOT tools
Date: Sun, 14 Sep 2014 04:24:26 +0000
Message-ID: <4075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4075
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go is supposed to be packaged with 3 tools: cover, vet, and godoc. While most of the things in the go.tools suite can be installed separately, these tools install into $GOROOT instead of $GOPATH. And on NixOS, the $GOROOT directory lives in a read-only subdir in /nix/store.

Include all 3 tools in the standard installation. Right now, godoc tests do not pass, but it seems like that should be tackled as a separate ticket, rather than blocking people's ability to use godoc, vet, and (in particular) cover.

This fixes #3930.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4075
base-commit: 7068828389390dca066fb1062bd27148d49339d4
