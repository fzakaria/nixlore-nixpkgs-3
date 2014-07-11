From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cjdns declarative configuration
Date: Fri, 11 Jul 2014 04:21:33 +0000
Message-ID: <3241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At present the cjdns service reads a user generated config from /etc.
This PR generates the node secret key and stores it in /etc, and embeds the rest of the configuration in the systemd unit. The secret is not updated until it goes missing from the file.

In this way the same configuration can be copied between machines without addresses clashing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3241
base-commit: d9b13c1eb1b6834461c43f378c0b9ba9318c0225
