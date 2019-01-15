From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: create simple tests for all builtin languages
Date: Tue, 15 Jan 2019 18:33:21 +0000
Message-ID: <53999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53999
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel 0.21 clears the `PATH` to `/usr/bin:/bin`, which means all built-in binaries aren’t found anymore when trying to call them from `PATH` on nixos (they expect it to work on every distribution). This means there’s a bit of patching to do.

https://github.com/NixOS/nixpkgs/pull/53988 already fixed the path for python, but these languages are still missing: 

* `Java`
* `golang`
* `C++`

We need to create analogous tests for all of them to catch errors in the distribution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53999
