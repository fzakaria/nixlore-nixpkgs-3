From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Screen configuration in /etc/screenrc
Date: Sun, 27 Jan 2013 19:26:37 +0000
Message-ID: <280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is in general possible to add a global screen configuration, but the nixpkgs screen package does not generate one. Most people only use a per-user configuration, of course.

I saw two options:
1. Parametrise the screen package with the configuration file. While pure, this would require rebuilding screen for every change and would make it impossible to use binary packages.
2. Set screen to use the global /etc/screenrc. Use this in conjunction with the nixos "etc" configuration option, and it should be possible to deal with.

While not entirely happy, as it is slightly impure, I chose option (2): I think it is a strict improvement over the status quo and should be workable.

(Oh and yes, I am absolutely militant about Ctrl-a being a stupid escape sequence for screen.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280
base-commit: dd3c83a5ffd18b38a504dbb008da6a34091f2e91
