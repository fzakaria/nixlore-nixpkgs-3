From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] (wip) init infer at v0.15.0
Date: Mon, 15 Jul 2019 00:56:11 +0000
Message-ID: <52408.c511249901@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408#issuecomment-511249901
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you should use `buildOcaml` and `buildDunePackage`. `opam-lock` I saw several months ago in channel, search in history. It would be hard to implement build phase by opam (by several reasons: opam trying to download dependencies, but nix must to know about all the dependencies before the building start. And even if you have builded dependencies cache (opam's switch), it would be hard to reuse it, because `ocamlc` hardcode ablosute paths in ocaml bytecode, and `opam` do same in opam's switch and opam's root configuration. So if you would try this, use symlinks to mimic same paths at build phase).
