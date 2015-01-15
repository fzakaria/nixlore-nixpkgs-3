From: "brendanlong" <brendanlong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: Update to version 1.4.1.
Date: Thu, 15 Jan 2015 23:37:14 +0000
Message-ID: <5797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5797
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had to fix the code that was trying to make sure the go-\* folders get renamed to just "go". The problem was that the postUnpack step was creating the "go" directory, which caused `if [ ! -d go ]` to always fail.

I also removed the -v from the `cp` since it was annoying and made it hard to debug.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5797
base-commit: 415b32311f1f35e1cca63735ed093d2b5a7ae1a9
