From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Notmuch: fix build on darwin
Date: Fri, 17 Oct 2014 16:35:37 +0000
Message-ID: <4570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4570
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch requires this fix to [talloc](https://github.com/NixOS/nixpkgs/pull/4557)

But with talloc and notmuch patched, I am able to build and run notmuch on darwin.

The first patch changes a bunch of hardcoded paths to test scripts whose shebangs are patched; some of these paths did not exist in my build; not sure why.

The second changes `bin/notmuch` from linking to relative `libnotmuch.3.dylib` to linking to an absolute path, otherwise the dylib is not found at runtime.  The command `otool -L .../bin/notmuch` shows the dylib links on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4570
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
