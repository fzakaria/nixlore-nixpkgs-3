From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: fix dependency propagation
Date: Sat, 16 Nov 2019 04:34:57 +0000
Message-ID: <73401.c554603602@nixpkgs.nixlore.dev>
In-Reply-To: <73401@nixpkgs.nixlore.dev>
References: <73401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73401#issuecomment-554603602
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the “dune-package” file you mention, the `(requires … ppx_tools_versioned)` line is followed by `(ppx_runtime_deps lwt)`. Similarly, in the “META” file, there are a `requires(ppx_driver) = "… ppx_tools_versioned"` clause and a `requires(-ppx_driver) = "lwt"`. So this is not related to dune.

This package has different sets of dependencies depending on how you use it. I thought that these two sets could roughly correspond to the `buildInputs` and the `propagatedBuildInputs`. But it’s probably more complex than that.

Regarding zlib and cryptokit, can it be the case that it is an upstream bug? If you ask `pkg-config`: “how to link to `zlib`”? (aka “pkg-config --libs zlib”), you’ll get an answer like this: `-L/nix/store/m…0-zlib-1.2.11/lib -lz`. However, the build system of `cryptokit` has only partial information: https://github.com/xavierleroy/cryptokit/blob/8895c61c75e30b95ed9b475e4f7bb0151d8d89d8/_oasis#L83
