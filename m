From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sat, 28 Jul 2018 17:40:23 +0000
Message-ID: <44181.c408623738@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-408623738
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an interesting issue here: should the Bazel derivation declare all the Nix tools as dependencies? The resulting Bazel is fine to use without the Nix tools as long as no c/c++ code is built, or c/c++ code is built using custom `CROSSTOOL` files, instead of using the default ones.

It might be hard to find out which dependencies to use in your profile to use the default `CROSSTOOL` files if we don't include them unconditionally though.
