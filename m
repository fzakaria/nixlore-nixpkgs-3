From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use "pipefail" in setup.sh
Date: Fri, 10 Oct 2014 09:50:52 +0000
Message-ID: <4453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4453
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of checking if patches exist (and to possibly prevent such bugs in future) we can just enable pipefail for the whole script. I've looked through it and I think that nothing should break (we don't have possibly failing pipes besides patch uncompressing one). cc @edolstra , #4445

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4453
base-commit: ca3ecb56ae5a0a5b675ebecdb819a0b97c547df0
