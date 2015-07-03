From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Fri, 03 Jul 2015 02:26:15 +0000
Message-ID: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the old Bundler infrastructure. The old setup required a ton of monkey-patches and convoluted acrobatics to get Bundler to purely install gems in a single prefix [1].

This takes a different approach: we use a smaller set of patches to allow us to install gems into their own prefix, and then create a symlink forest to present Bundler with one prefix, and then write out a bunch of Bundler-aware binstubs into the tree [2].

This should be much more robust and easier to maintain (there's still some trickiness, but that's inevitable with Bundler's design).

---
1. Bundler _requires_ that all gems exist in one prefix - it's an assumption that is pervasive in the Bundler codebase.
2. "binstub" is the what the Ruby community call their executable wrappers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8612
base-commit: 47545e4a230a76d437f75a9f5d92073dda9e33d5
