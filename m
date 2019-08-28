From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] dhall-json: fix build
Date: Wed, 28 Aug 2019 07:45:04 +0000
Message-ID: <67438.c525625111@nixpkgs.nixlore.dev>
In-Reply-To: <67438@nixpkgs.nixlore.dev>
References: <67438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525625111
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil's explanation in https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019 is exactly right. Manual changes to `hackage-packages.nix` in `master` may cause merge errors on `haskell-updates` that break the automatic scripts and should be avoided. Generally speaking, changes to `configuration-hackage2nix.yaml` almost always need to be merged to `haskell-updates` to achieve the correct effect.
