From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hex2nix needs updating
Date: Tue, 13 Jun 2017 15:51:17 +0000
Message-ID: <26544.c308162121@nixpkgs.nixlore.dev>
In-Reply-To: <26544@nixpkgs.nixlore.dev>
References: <26544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26544#issuecomment-308162121
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hex-packages.nix` it generated made `nix-build -A beamPackages` fail, not only because neither `stdenv.lib.licenses.lpgl3` nor `stdenv.lib.licenses.lpgl1` exist. It also had trouble with `riak_pb_2.3.0-1-beta1`.

I'm not sure I understand what's going on here enough to contribute meaningfully at this time, but as it stands, this is quite broken for me. Running `hex2nix` also takes way too long.

Perhaps it's time we rewrite it not to generate expressions for and build the entirety of hex.pm, but rather just a curated subset for those packages we need. It would also be great to have a tool that behaves like `cabal2nix` or `mvn2nix` that reads a `rebar.config` and generates a Nix expression from that, including expressions for any Hex package dependencies.
