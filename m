From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Stdenv setup misc cleanups
Date: Wed, 12 Jul 2017 18:30:42 +0000
Message-ID: <27336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27336
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@grahamc showed me shellcheck, which I am now quite fond of. In order to tightening things up so https://github.com/NixOS/nixpkgs/pull/26805 is easier to debug, I did these clean ups.

I left the `# shellcheck disable=...` in there in hopes we can eventually make it a test. A lot of this quoting doesn't by us much since other things block store paths with whitespace, but shellcheck can also make switching to`set -u` feasible, which is definitely worthy of static analysis.

This is easiest to review commit-by-commit:

1. Use associative arrays to accumulate deps. Then instead of doing huge pattern match just check the key, and do get out deps iterator through keys.
2. Shell check
3. Few style + error handling things on `substitue`

###### Things done

Rebuilt Linux and Darwin stdenvs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27336
base-commit: a889454869e4f7d5ba6067ebcc0ba7fcd26e4417
