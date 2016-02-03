From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundler-head is older than bundler
Date: Wed, 03 Feb 2016 04:23:45 +0000
Message-ID: <12785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12785
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into https://github.com/NixOS/nixpkgs/commit/10054a676a2e8cb21c1f5eee89a9d73166be8fb1 I was surprised to find that in both master and release-15.09, `bundler` is much newer than `bundler-head`. From https://github.com/bundler/bundler/commit/a2343c9eabf5403d8ffcbca4dea33d18a60fc157, you can see that the commit (which is used by `bundler-head` in both master and release-15.09) is included in releases since v1.8.0pre, where as `bundler` uses v1.10.6 and v1.10.5 in master and release-15.09, respectively.

In master, `bundler-head.nix` is not used at all. I'll follow with a PR that removes the file.

In release-15.09, `bundler-head.nix` is used by [`bundler-env`](https://github.com/NixOS/nixpkgs/blob/17b940568571ebc81344cf22740e8452157556eb/pkgs/development/interpreters/ruby/bundler-env/default.nix#L21), which I guess is for backward compatibility. To fight the non-deterministic fetchgit, I propose replacing https://github.com/bundler/bundler/commit/a2343c9eabf5403d8ffcbca4dea33d18a60fc157 with the latest minor release of the oldest major release containing the commit, which is v1.8.9. I'll also follow with a PR that does this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12785
