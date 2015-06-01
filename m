From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualboxGuest: replace requires/after with bindsTo
Date: Mon, 01 Jun 2015 11:49:06 +0000
Message-ID: <8113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8113
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise multi-user.target is not met until 90 seconds of waiting for the device have passed. Looks like `ConditionVirtualization` is considered too late down the dep graph.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8113
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
