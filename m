From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make hash-breaking cleanups avoided in #26007
Date: Mon, 26 Jun 2017 18:50:45 +0000
Message-ID: <26881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26881
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PR #26007 used these to avoid causing a mass rebuild. Now that we know things work, I'm doing a cleanup of all the individual derivations. Beyond tidiness for tidiness's sake, I think this is very important because people write packages by copying existing packages, so it's important to demonstrate the intended idem.

Some of the core infrastructure also needs a cleanup, but I'm leaving that in https://github.com/NixOS/nixpkgs/pull/26805 as it will take more effort to get correct

###### Things done

 - mass rebuild tests: http://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-staging

 - cross tests: http://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-scratch

-----------

CC @Dridus @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26881
base-commit: d61c22341b00171b53697164cb8241184979d14c
