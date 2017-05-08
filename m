From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linker limit workaround on Darwin causes buildEnv environments to conflict
Date: Mon, 08 May 2017 21:17:26 +0000
Message-ID: <25627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25627
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In commit 7131e06214560625cc85b89d93df3764d223a6e6, a workaround was introduced to link all Haskell dylibs from a `lib/links` directory. However, this directory is installed into any environment that builds a Haskell executable, causing environments made with `buildEnv` to conflict in those files.

Since I have many such environments in my configuration, this change forces me to maintain a set of priorities.  It would be better if the links directory was somehow made local to the buildEnv.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25627
