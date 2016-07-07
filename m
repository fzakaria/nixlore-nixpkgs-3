From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnutls: make "nettools" optional on non-Linux
Date: Thu, 07 Jul 2016 18:32:58 +0000
Message-ID: <16783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16783
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

"nettools" does not seem to be needed for gnutls to work on
Darwin. "nettools" is only available on Linux systems, so make it an
"optional" build input for gnutls. This should fix some evaluation
errors in Darwin.

"nettools" was introduced in commit 325dafe82b74cf7d1c4883cd1ba4909741672eb0.

cc @vcunat, @leenaars

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16783
base-commit: a2ebf45b4708d6103c77734e04d9067e57ea5cd5
