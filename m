From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] added cmake flag to prevent autodetection of SDK directory
Date: Wed, 27 May 2015 19:21:54 +0000
Message-ID: <8023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8023
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Liblapack was failing to build on OS X, complaining about impure paths. Turns out cmake autodetects the Apple SDK path and passes it in as an argument to gfortran under the `-isysroot` argument, which blows things up when `NIX_ENFORCE_PURITY=1`. This overwrites that and things build happily.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8023
base-commit: 8ac4521fee439637203c083d45f5f9768dbfc81e
