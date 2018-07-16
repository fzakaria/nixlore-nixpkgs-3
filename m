From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Mon, 16 Jul 2018 19:01:55 +0000
Message-ID: <43618.c405346994@nixpkgs.nixlore.dev>
In-Reply-To: <43618@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#issuecomment-405346994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closely related: in the past few days I was thinking a bit about the nixos vs. nixpkgs split we have on Hydra.  I think it complicates the situation of staging-next (formerly of staging), because the decision whether to merge needs to take into account all: nixos tests (linux) and packages including darwin ones.  Moreover, the nixos+nixpkgs split makes spotting "regressions against master" more difficult &ndash; and that seems important as aarch64 and darwin have relatively high failing counts on Hydra (they do so even on 18.03).  I think the main blocker of comparisons is the `nixpkgs.` nesting in `release-combined.nix`.
