From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 02:50:40 +0000
Message-ID: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory this is entirely moot, because these should be used after
the shebang line is rewritten, but this makes them much more likely to
work if they do get run as-is on non-NixOS systems, particularly those
that do not use bash for their /bin/sh (including Ubuntu and Debian).

Moving the -e to a separate line makes it stick even if somebody
invokes them as "bash nix-prefetch-something" for whatever reason.

This makes me wonder: is there a canonically correct shebang line
to use for shell scripts in nixpkgs?  If not, should there be one?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9509
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
