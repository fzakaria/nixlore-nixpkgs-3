From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.services.<service>.serviceConfig should support multiple entries per option
Date: Thu, 22 Sep 2016 08:50:33 +0000
Message-ID: <18838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are several options like `ExecStart`, `DeviceAllow`, or `Environment`
which can be specified multiple times in systemd units,
where nix only allow one instances due type restrictions.
This leads to ugly workarounds, when multiple entries would be needed (example: https://github.com/NixOS/nixpkgs/pull/17933, https://github.com/NixOS/nixpkgs/pull/18822).

The only idea I had, was to support lists as arguments as well, 
as single arguments. However this reminds a little bit of perl, where functions act different depending
on the argument type passed, so this may lead to unpleasant surprises.

Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18838
