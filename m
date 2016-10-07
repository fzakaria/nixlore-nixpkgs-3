From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] man-db: wrap groff instead of compiling in
Date: Fri, 07 Oct 2016 10:41:41 +0000
Message-ID: <19323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19323
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #18986
- [x] NixOS
- [ ] OS X
- [ ] Linux
  - [x] Tested execution of `man` and `man systemd.time`

Some manpages, e.g. `systemd.time` were broken in a way that they
were rendered from the beginning after part of the page, and then only
lasted for maybe a third of their length.

So we just add groff in the wrapper instead of the configure phase like
every other distribution seems to do, and that fixes it.
Patch by @Mic92.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19323
base-commit: ca6b9be5d197f19a59862f9c64b17fcda77e463d
