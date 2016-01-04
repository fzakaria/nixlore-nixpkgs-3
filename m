From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boot: don't use makeWrapper
Date: Mon, 04 Jan 2016 14:40:28 +0000
Message-ID: <12136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12136
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes boot work as shebang, which was previously broken.
makeWrapper was kind of unnecessary here anyway, because boot already _is_ a shell script.
My way of adding to the script here is kind of a hack, but it restores full functionality, and I don't have any particularly cleaner ideas.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12136
base-commit: 8f6ae032c0df7d135fe717e19f6d59545892f6b8
