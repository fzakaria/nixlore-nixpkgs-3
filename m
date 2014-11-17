From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: add version with no private key access rights check
Date: Mon, 17 Nov 2014 15:56:35 +0000
Message-ID: <5015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5015
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This improves fetchgitPrivate experience, as one doesn't need anymore to copy private keys for each nixbld\* user and set ssh_config accordingly. A more proper way would be to add a configuration option into ssh_config and submit the patch to the upstream, however this requires much more work -- I think this solution is good enough as this option (if added) shouldn't ever be used by an end user, and we have only one specific usecase.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5015
base-commit: a7ea8bea2614d602cb2f30188534e100b9f36e65
