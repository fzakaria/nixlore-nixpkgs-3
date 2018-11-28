From: "guaraqe" <guaraqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: upgrade from 6.1 -> 6.1-20181027
Date: Wed, 28 Nov 2018 16:25:49 +0000
Message-ID: <51181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51181
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backporting from this PR: https://github.com/NixOS/nixpkgs/pull/49859
Needed as commented here: https://github.com/NixOS/nixpkgs/issues/49787

###### Original message

This includes fixes for CVE-2018-10754.

While we're changing things, also set the `--with-manpage-format=normal`
configure flag, which prevents the `configure` script from looking in
/usr to determine whether to compress manpages. This was already the
format on NixOS (where these directories don't exist), but making this
explicit makes the build more reproducible on other distros.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51181
base-commit: 8c853e668298c45b80fd693a9c55a3af1e7680c6
