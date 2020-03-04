From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "defaultGemConfig: remove asciidoctor-diagram JARs"
Date: Wed, 04 Mar 2020 16:44:12 +0000
Message-ID: <81737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81737
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1ac11cc1c1858af1cef725d68cacf7102366e588.

asciidoctor-diagram starts Java processes, so the JARs are necessary
on all platforms.

See https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-594576339.

@nomeata please test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81737
base-commit: 85befe90b0e041984c1d5d3116385ae49f0ecf88
