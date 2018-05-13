From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasview: fix build
Date: Sun, 13 May 2018 14:00:13 +0000
Message-ID: <40433.c388628924@nixpkgs.nixlore.dev>
In-Reply-To: <40433@nixpkgs.nixlore.dev>
References: <40433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40433#issuecomment-388628924
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji neither x86 nor aarch64 built previously according to Hydra:

* https://hydra.nixos.org/job/nixos/unstable-aarch64/nixpkgs.sasview.aarch64-linux/all
* https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.sasview.x86_64-linux/all

It appears to be a dependency failure (`sasmodels` and the broken fixed-output derivation), but we won't break anything, so I'd go for restricting.
In case anybody needs `sasview` on `aarch64` and has the resources to sufficiently fix and test it he can go for it, right?
