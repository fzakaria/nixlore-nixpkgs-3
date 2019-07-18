From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/cups fixes
Date: Thu, 18 Jul 2019 21:53:12 +0000
Message-ID: <65040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some changes to the NixOS CUPS module. Summaries:

- Set CUPS_DATADIR globally
- only enable cups service when startWhenNeeded = false
- include /var/run/cups/cups.sock in ListenStreams
- ~Disable webInterface by default (can be reenabled with ```webInterface = true```)~
- Use socket-based activation by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65040
base-commit: dd49cf711e3139fec2eca26f31c2ffd8b5c5873b
