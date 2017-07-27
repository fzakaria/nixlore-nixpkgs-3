From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add test for ACME
Date: Thu, 27 Jul 2017 11:46:01 +0000
Message-ID: <27683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27683
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this is only a very basic test which gets certificates via the `enableACME` option of the `nginx` module.

However the main reason why I'm not directly merging and putting this up for review is that the complexity here lies in the support-modules needed for the test. The support modules are for running a [Boulder](https://github.com/letsencrypt/boulder) instance along with a DNS resolver (as a separate module).

For details about the implementation, see the commit messages and the comments at the start of the respective support modules.

Cc: @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27683
base-commit: 107d931b4431927b569ba3281bab2aaa4516bc76
