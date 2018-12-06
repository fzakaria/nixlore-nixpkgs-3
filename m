From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Decide and document scope of configuration
Date: Thu, 06 Dec 2018 18:41:22 +0000
Message-ID: <51630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51630
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To what degree should configuration be handled in nix?

We have a number of related issues:
- Purity in /etc (#3192 #22005)
- Only a subset of options are exposed in nixpkgs (Compare https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ssh/sshd.nix and https://linux.die.net/man/5/sshd_config), many GitHub issues created for exposing options (#30475 #33282)
- Unclear handling of defaults in options (https://github.com/NixOS/nixpkgs/pull/50849#pullrequestreview-176969593)
- Configurations can depend on `/nix/store` paths (eg systemd unit path to binary, lighthttpd config wants path to perl)

Some questions:
- Should we describe configuration options in nixpkgs? All or a subset?
- Do we generate configuration in Nix then write it out, or attempt to patch a copied config?
- Can we reasonably make `/etc` readonly?
- What parts of a system should be mutable? Users? Services? Containers? Passwords? Network?

Some opinions:
- Mirroring upstream configuration options is too much maintenance burden, too hard to get right
- Allow arbitrary configuration options, validating/type checking where possible
- Implicitly use upstream defaults
- Services should "do the right thing" by default. Log to systemd journal, put mutable state in correct directories.
- It should be hard to get into a broken configuration (like bad network config), but it should be easy to get out of one.

Please post your thoughts and ideas!

Edit: Removed questions of bootstrapping

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51630
