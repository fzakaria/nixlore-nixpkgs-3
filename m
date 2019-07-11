From: "roman-kashitsyn" <roman-kashitsyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.sphinxcontrib_plantuml: use top-level plantuml
Date: Thu, 11 Jul 2019 12:46:14 +0000
Message-ID: <64625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64625
X-GitHub-Login: roman-kashitsyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`plantuml` declared in python packages implicitly captures graphviz python library instead of the top-level package and thus doesn't work property after installation, trying to access
`/nix/store/<hash>-python2.7-graphviz-0.10.1/bin/dot` and failing to find it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64625
base-commit: 336bfbd40d6cac56c248fecd8b2bf0014f1d48ac
