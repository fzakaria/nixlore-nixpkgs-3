From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.0 -> 20.1
Date: Wed, 08 Nov 2017 06:09:02 +0000
Message-ID: <31380.c342720453@nixpkgs.nixlore.dev>
In-Reply-To: <31380@nixpkgs.nixlore.dev>
References: <31380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31380#issuecomment-342720453
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean that the documentation does not mention that erlang is available with ODBC or without X and how to install them, then please update it. Otherwise it seems up to date. (It has been updated in #26668.)

`beam.interpreters` and `beam.packages.erlang` (aka `beamPackages`) are two different sets of packages. It seems that `nix-env -f "<nixpkgs>" -qaP -A beamPackages` must have been failing with `error: hex-packages.nix:1550:9 called without required argument ‘redix_0_3_6’` since #16122. This is quite unfortunate. @gleber, could you help fix this?
