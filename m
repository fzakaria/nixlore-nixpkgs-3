From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: don't generate sshd keys with DSA or ECDSA algorithms by default
Date: Fri, 22 May 2015 11:59:20 +0000
Message-ID: <7939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7939
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some people doubt that DSA and ECDSA keys offer good security and thus
recommend using ED25519 or RSA keys instead, so we make those algorithms our
default choices. Note that NixOS users can still choose whatever algorithms and
key sizes they please; these are just the defaults.

Further details can be found at:

  https://stribika.github.io/2015/01/04/secure-secure-shell.html

This patch resolves https://github.com/NixOS/nixpkgs/issues/5809.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7939
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
