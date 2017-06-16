From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Fri, 16 Jun 2017 03:26:23 +0000
Message-ID: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As outlined in https://github.com/NixOS/nixpkgs/commit/cb59381eee5e89079cc855e52777dae7dc29263d#commitcomment-22565238, add a package for dnssec roots and use them in a few packages.

I chose to include an update script and commit `root.keys` into nixpkgs rather than using a fixed output derivation because unbound itself depends on the location of `root.keys`.

~Do we need `root.ds`?~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26613
base-commit: a889454869e4f7d5ba6067ebcc0ba7fcd26e4417
