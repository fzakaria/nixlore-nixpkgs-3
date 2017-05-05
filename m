From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Adding some Jane Street packages at version 0.9 (in progress)
Date: Fri, 05 May 2017 14:03:24 +0000
Message-ID: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request is mostly to get comments from OCaml packages (especially Jane Street packages) maintainers.

It seems that Nixpkgs contains lots of Jane Street packages at version 113.33.03.
Recently they have been moving to 0.9 with (it seems) quite a few differences in the way those are compiled / installed.
I need a few of these packages at version 0.9+, among them sexplib.
I have created the builder `newBuildOcamlJane` to generically build any of those packages. I'd appreciate feedback on that.
I've also added a package for sexplib version 0.9.1: at first I just wanted to replace version 113.33.03 with version 0.9.1 but a lot of packages depend on it, so it implies updating many many packages. Also some of the new versions of these packages have new dependencies, so it requires adding new packages as well. I am ready to do it, but I'd like feedback before.

Do you mind the new builder and does it seem OK to you? I probably could have modified the current builder to check if the version is before or after v0.9 but that would have been more complex and would have created unnecessary dependencies.

Do you confirm that updating all those packages (at once) is the way to go?

cc @maurer @ericbmerritt @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25534
base-commit: 779ae064674aa9645bcefaacbc83f942e2ef759f
