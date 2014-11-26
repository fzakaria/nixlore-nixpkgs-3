From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 18:37:25 +0000
Message-ID: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file conf.d/52-infinality.conf loads the upstream-default Infinality
settings unconditionally. We should not do this for two reasons:
1. We don't set the environment variables the FreeType part of
Infinality needs, so it's not actually activated! All the Infinality
fontconfig settings will do without the environment variables is
activate some font substitutions!
2. The settings in infinality/infinality.conf are intended to be
user-customizable. We should have a NixOS module for this, but that's
impossible if fontconfig forcibly loads the upstream default config.

@vcunat Do you have comments or objections before I merge this into staging?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5140
base-commit: 1e5242931b938e2e5ae79ee7c7d2cf567024090b
