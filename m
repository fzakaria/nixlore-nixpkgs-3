From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Tue, 06 Feb 2018 19:25:52 +0000
Message-ID: <34657.c363536327@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-363536327
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that `native_compute` does work on NixOS. It only depends, at run-time, on `coq.ocaml` (aka the version of OCaml that has been used to build Coq).

There are indeed two ways to make the user experience less surprising: either wrap the Coq binaries (`coqtop`, `coqc`, `coqtop.byte`, etc.) to ensure that the right OCaml tools can be found; or fix the way these tools are searched (e.g., as is done for `csdp`).

Quick work-around: add `coq.ocaml` in your shell (`nix-shell -p coq coq.ocaml …`).
