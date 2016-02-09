From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhparams service: init
Date: Tue, 09 Feb 2016 23:29:45 +0000
Message-ID: <12912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12912
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a service which generates Diffie-Hellman parameters for daemons that need them. Parameters are stored in `/var/lib/dhparams` by default. I've added some documentation describing their purpose and example settings for nginx (analogous to our acme module).

I've found out about #11505 post-factum. The main difference between our solutions is that I don't store generated parameters in the Nix store, avoiding non-determinism. Personally I like that solution more (a thought of purposely non-deterministic Nix outputs contradicts my views on Nix ~_^), but I understand some advantages of doing it as an output and am open for discussion.

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12912
base-commit: c9f4d714fe4638ac939e3494ba4b781d59b6a549
