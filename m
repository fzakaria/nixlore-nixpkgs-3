From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: add warning for ineffective nixpkgs config
Date: Sun, 24 Feb 2019 22:21:25 +0000
Message-ID: <56322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56322
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs.config.virtualbox.enableExtensionPack doesn't do anything, but
used to. Add a warning for the unsuspecting.

###### Motivation for this change

When testing a [virtualbox update](https://github.com/NixOS/nixpkgs/pull/53120), I complained about a non-working expansion-pack, while running afoul of having it misconfigured myself (sorry for that, @ptrhlm)

###### Things done

Tested positive and negative.

I wonder, whether we should re-introduce the config option, though. I don't like needing os-level configuration for using the expansion pack.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56322
base-commit: f2a1d5b0c6c13d1d3f8244b01fb7554ddbe1cc3c
