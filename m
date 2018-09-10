From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networking.hostId: fix cmd in description
Date: Mon, 10 Sep 2018 19:46:23 +0000
Message-ID: <46495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46495
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pad the hex literal with leading zeros to the required length of 8 bytes (32 bit).

#### Question to reviewers:
As `/etc/machine-id` is already a random, lower-case hex string, why not just use `head -c 8 /etc/machine-id`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46495
base-commit: 575f2cc3bd25a873cf20044c98307a13eb428c59
