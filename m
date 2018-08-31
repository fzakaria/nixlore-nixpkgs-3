From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Fri, 31 Aug 2018 15:35:53 +0000
Message-ID: <45806.c417702490@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417702490
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Aarch, you should remove the line https://github.com/NixOS/nixpkgs/blob/dde959a8965af69e19a4bf7b246095a97dc3dbc8/pkgs/top-level/all-packages.nix#L7132 that forces to use OCaml 4.05 to build `opam`.

Regarding Darwin, I don’t think `opam-2` can be built on this platform with `nixpkgs`: it depends on `mccs`, which has been broken for a while (see bug report: https://github.com/AltGr/ocaml-mccs/issues/12).
