From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ip-up.target won't be activated in nixos-containers
Date: Wed, 30 Mar 2016 07:05:43 +0000
Message-ID: <14314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14314
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have some systemd services that are `wantedBy` the `ip-up.target`. This target is not available and won't get activated in nixos-containers and (probably) also lxc/docker containers.

What is the correct, universal target for services that require ip connectivity? `network.target`? In my tests, `network.target` works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14314
